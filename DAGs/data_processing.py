from datetime import datetime
import pandas as pd
from airflow import DAG
from airflow.operators.python import PythonOperator
from airflow.providers.google.cloud.operators.gcs import GCSListObjectsOperator
from airflow.operators.dagrun_operator import TriggerDagRunOperator
import gcsfs

# Constants
SOURCE_BUCKET = "democloud12"  # Source bucket name
DEST_BUCKET = "puppy01"  # Destination bucket name
EXCLUDED_FILES = ["us_public_holidays_2023.csv", "us_public_holidays_2024.csv"]  # Files to exclude from processing
COPY_FILES = ["us_public_holidays_2023.csv", "us_public_holidays_2024.csv"]  # Files to copy directly

default_args = {
    "owner": "airflow",
    "depends_on_past": False,
    "email_on_failure": False,
    "email_on_retry": False,
    "retries": 1,
}

# Define CBSA mapping dictionary
county_to_cbsa = {
        'Calaveras': {'cbsa_code': 14300, 'cbsa': 'San Andreas, CA'},
        'Colusa': {'cbsa_code': 49700, 'cbsa': 'Yuba City, CA'},
        'Glenn': {'cbsa_code': 17020, 'cbsa': 'Chico, CA'},
        'Mariposa': {'cbsa_code': 32900, 'cbsa': 'Merced, CA'},
        'Mono': {'cbsa_code': 35100, 'cbsa': 'Mammoth Lakes, CA'},
        'Plumas': {'cbsa_code': 49700, 'cbsa': 'Yuba City, CA'},
        'Siskiyou': {'cbsa_code': 47420, 'cbsa': 'Medford, OR'},
        'Trinity': {'cbsa_code': 39820, 'cbsa': 'Redding, CA'},
        'Amador': {'cbsa_code': 40900, 'cbsa': 'Sacramento-Roseville-Arden-Arcade, CA'},
        'Brewster': {'cbsa_code': 15500, 'cbsa': 'Alpine, TX'},
        'Culberson': {'cbsa_code': 48620, 'cbsa': 'Alpine, TX'},
        'Polk': {'cbsa_code': 26420, 'cbsa': 'Houston-The Woodlands-Sugar Land, TX'},
        'Karnes': {'cbsa_code': 41700, 'cbsa': 'San Antonio-New Braunfels, TX'},
        'Freestone': {'cbsa_code': 47380, 'cbsa': 'Waco, TX'},
        'Hamilton': {'cbsa_code': 17460, 'cbsa': 'Cincinnati, OH-KY-IN'},
        'Holmes': {'cbsa_code': 17460, 'cbsa': 'Cincinnati, OH-KY-IN'},
        'Holmes': {'cbsa_code': 12420, 'cbsa': 'Panama City, FL'},
        'Liberty': {'cbsa_code': 12420, 'cbsa': 'Panama City, FL'},
        'Hamilton': {'cbsa_code': 47420, 'cbsa': 'Valdosta, GA'}

}

### Utility Functions ###
def list_files(**kwargs):
    """List all files in the source bucket."""
    fs = gcsfs.GCSFileSystem()
    files = fs.ls(f"gs://{SOURCE_BUCKET}")
    file_names = [file.split('/')[-1] for file in files]
    kwargs['ti'].xcom_push(key='file_list', value=file_names)


def filter_files(**kwargs):
    """Filter out excluded files from the list."""
    file_list = kwargs['ti'].xcom_pull(key='file_list', task_ids='list_files_task')
    filtered_files = [file for file in file_list if file not in EXCLUDED_FILES]
    kwargs['ti'].xcom_push(key='filtered_files', value=filtered_files)


def process_files_task(**kwargs):
    """Process all files step by step."""
    filtered_files = kwargs['ti'].xcom_pull(key='filtered_files', task_ids='filter_files_task')
    fs = gcsfs.GCSFileSystem()

    for file_name in filtered_files:
        with fs.open(f"gs://{SOURCE_BUCKET}/{file_name}", 'r') as f:
            df = pd.read_csv(f)

        # Step 1: Check duplicates
        duplicates = df[df.duplicated()]
        if not duplicates.empty:
            print(f"{file_name} has {len(duplicates)} duplicate rows.")
        else:
            print(f"{file_name} has no duplicate rows.")

        # Step 2: Check missing values
        missing = df.isnull().sum()
        if missing.any():
            print(f"{file_name} missing values per column:")
            print(missing[missing > 0])
        else:
            print(f"{file_name} has no missing values.")

        # Step 3: Drop unnecessary columns
        columns_to_drop = [
            "state_code", "county_code", "site_number", "poc", "latitude", "longitude",
            "datum", "sample_duration_code", "sample_duration", "pollutant_standard",
            "event_type", "observation_count", "observation_percent", "validity_indicator",
            "first_max_hour", "method_code", "method",
            "local_site_name", "site_address", "city", "cbsa_code", "date_of_last_change",
        ]
        if "PM10" in file_name or "PM25" in file_name:
            columns_to_drop.append("first_max_value")
            df.rename(columns={"arithmetic_mean": "Daily_Mean_Concentration"}, inplace=True)
        elif "Ozone" in file_name or "CO" in file_name:
            columns_to_drop.append("arithmetic_mean")
            df.rename(columns={"first_max_value": "Daily_Max_8-hour_Concentration"}, inplace=True)
        elif "SO2" in file_name or "NO2" in file_name:
            columns_to_drop.append("arithmetic_mean")
            df.rename(columns={"first_max_value": "Daily_Max_1-hour_Concentration"}, inplace=True)

        df.drop(columns=columns_to_drop, errors='ignore', inplace=True)

        # Step 4: Drop rows with null AQI values
        if 'aqi' in df.columns:
            df.dropna(subset=['aqi'], inplace=True)

        # Step 5: Fill missing CBSA values
        if 'County' in df.columns:
            def fill_missing_cbsa(row):
                if row['County'] in county_to_cbsa:
                    if pd.isnull(row.get('CBSA_Code')):
                        row['CBSA_Code'] = county_to_cbsa[row['County']]['cbsa_code']
                    if pd.isnull(row.get('CBSA_Name')):
                        row['CBSA_Name'] = county_to_cbsa[row['County']]['cbsa']
                return row

            df = df.apply(fill_missing_cbsa, axis=1)

        # Step 6: Rename columns
        rename_mapping = {
            'aqi': 'Daily_AQI_Value',
            'cbsa': 'CBSA_Name',
            'parameter_code': 'AQS_Parameter_Code',
            'parameter': 'AQS_Parameter_Description',
            'date_local': 'Date',
            'units_of_measure': 'Units',
            'state': 'State',
            'county': 'County',
        }
        df.rename(columns=rename_mapping, inplace=True)

        # Save processed data to `puppy01`
        dest_path = f"gs://{DEST_BUCKET}/{file_name}"
        with fs.open(dest_path, 'w') as f:
            df.to_csv(f, index=False)
        print(f"Processed file saved to: {dest_path}")

def copy_files_task(**kwargs):
    """Copy specific files directly from SOURCE_BUCKET to DEST_BUCKET."""
    fs = gcsfs.GCSFileSystem()

    for file_name in COPY_FILES:
        source_path = f"gs://{SOURCE_BUCKET}/{file_name}"
        dest_path = f"gs://{DEST_BUCKET}/{file_name}"

        with fs.open(source_path, 'r') as src_file:
            with fs.open(dest_path, 'w') as dest_file:
                dest_file.write(src_file.read())

        print(f"Copied file: {file_name} from {SOURCE_BUCKET} to {DEST_BUCKET}")

### DAG Definition ###
with DAG(
    "process_gcs_data",
    default_args=default_args,
    description="Process GCS data step by step",
    schedule_interval=None,
    start_date=datetime(2023, 1, 1),
    catchup=False,
    tags=["gcs", "data_processing"],
) as dag:

    list_files_task = PythonOperator(
        task_id="list_files_task",
        python_callable=list_files,
        provide_context=True,
    )

    filter_files_task = PythonOperator(
        task_id="filter_files_task",
        python_callable=filter_files,
        provide_context=True,
    )

    process_files_task = PythonOperator(
        task_id="process_files_task",
        python_callable=process_files_task,
        provide_context=True,
    )

    copy_files_task = PythonOperator(
        task_id="copy_files_task",
        python_callable=copy_files_task,
        provide_context=True,
    )

    trigger_next_dag = TriggerDagRunOperator(
    task_id='trigger_next_dag',
    trigger_dag_id='gcs_to_bigquery_load_all',  # Replace with the ID of the next DAG you want to trigger
    wait_for_completion=False,  
    )

    # Define task dependencies
    list_files_task >> filter_files_task >> process_files_task >> trigger_next_dag
    list_files_task >> copy_files_task >> trigger_next_dag