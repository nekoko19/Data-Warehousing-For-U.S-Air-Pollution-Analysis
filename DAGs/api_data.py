from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime, timedelta
from google.cloud import storage
import requests
import pandas as pd
import os

# Constants
BASE_URL = "https://aqs.epa.gov/data/api/dailyData/byState"
POLLUTANTS = {
    "SO2": "42401",
    "CO": "42101",
    "NO2": "42602",
    "PM10": "81102",
    "PM2.5": "88101",
    "Ozone": "44201",
}
STATES = {
    "California": "06",
    "Texas": "48",
    "Florida": "12",
}
YEARS = [2023, 2024]
GCS_BUCKET = "democloud12"
API_EMAIL = "tdatnguyen2910@gmail.com"
API_KEY = "khakimallard31"

default_args = {
    "owner": "airflow",
    "depends_on_past": False,
    "email_on_failure": False,
    "email_on_retry": False,
    "retries": 1,
    "retry_delay": timedelta(minutes=5),
}


# Function to fetch and save EPA data to GCS
def fetch_and_save_to_gcs(bucket_name, state_name, state_code, pollutant_name, pollutant_code, year):
    params = {
        "email": API_EMAIL,
        "key": API_KEY,
        "param": pollutant_code,
        "bdate": f"{year}0101",
        "edate": f"{year}1231",
        "state": state_code,
    }

    response = requests.get(BASE_URL, params=params)

    if response.status_code == 200:
        data = response.json().get("Data")
        if data:
            df = pd.DataFrame(data)
            filename = f"{pollutant_name}_{state_name}_{year}.csv"

            # Upload to GCS
            client = storage.Client()
            bucket = client.bucket(bucket_name)
            blob = bucket.blob(f"{filename}")
            blob.upload_from_string(df.to_csv(index=False), content_type="text/csv")

            print(f"Saved to GCS: raw_data/{filename}")
        else:
            print(f"No data for {pollutant_name} in {state_name} ({year})")
    else:
        print(f"Failed to fetch data for {pollutant_name} in {state_name} ({year}). Status Code: {response.status_code}")


def trigger_epa_crawling(**kwargs):
    for year in YEARS:
        for state_name, state_code in STATES.items():
            for pollutant_name, pollutant_code in POLLUTANTS.items():
                fetch_and_save_to_gcs(
                    bucket_name=GCS_BUCKET,
                    state_name=state_name,
                    state_code=state_code,
                    pollutant_name=pollutant_name,
                    pollutant_code=pollutant_code,
                    year=year,
                )


# Define the DAG
with DAG(
    dag_id="epa_data_pipeline_gcs",
    default_args=default_args,
    description="Fetch EPA data via API and store in GCS",
    schedule_interval=None,  # Trigger manually or on demand
    start_date=datetime(2023, 1, 1),
    catchup=False,
) as dag:

    # PythonOperator to fetch and save data
    fetch_data_task = PythonOperator(
        task_id="fetch_epa_data",
        python_callable=trigger_epa_crawling,
        provide_context=True,
    )
