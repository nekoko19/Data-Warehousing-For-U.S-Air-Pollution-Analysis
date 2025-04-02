from datetime import datetime
from airflow import DAG
from datetime import datetime
from airflow.operators.python import PythonOperator
from airflow.operators.dagrun_operator import TriggerDagRunOperator
from airflow import DAG
from airflow.providers.google.cloud.operators.bigquery import (
    BigQueryCreateEmptyDatasetOperator,
    BigQueryInsertJobOperator,
)
from airflow.providers.google.cloud.transfers.gcs_to_bigquery import GCSToBigQueryOperator
from airflow.providers.google.cloud.operators.gcs import GCSListObjectsOperator
from airflow.contrib.operators.bigquery_operator import BigQueryOperator
from google.cloud import storage

# Define constants

GCP_PROJECT_ID = 'golden-record-442103-b3'
GCS_BUCKET_NAME = 'puppy01'  # Your bucket name
BQ_DATASET = 'calidw'
DELIMITER = ','  # CSV delimiter
AUTO_DETECT = True  # Auto-detect schema


default_args = {
    'owner': 'airflow',
    'depends_on_past': False,
    'email_on_failure': False,
    'email_on_retry': False,
    'retries': 1,
}


def create_gcs_to_bq_tasks(**kwargs):
    """
    Generate tasks to load each file in GCS bucket (root level) to its own table in BigQuery.
    """
    ti = kwargs['ti']
    file_list = ti.xcom_pull(task_ids='list_gcs_files')
    if not file_list:
        raise ValueError("No files found in the specified GCS bucket!")
    for file_name in file_list:
        # Check if the file is a CSV
        if not file_name.endswith('.csv'):
            continue
        # Derive table name from the file name (remove file extension)
        table_name = file_name.replace('.csv', '')

        # Create a dynamic task for each file
        GCSToBigQueryOperator(
            task_id=f'load_to_bq_{table_name.replace("/", "_")}',
            bucket=GCS_BUCKET_NAME,  # Corrected argument
            source_objects=[file_name],
            destination_project_dataset_table=f"{BQ_DATASET}.{table_name}",
            skip_leading_rows=1,
            source_format='CSV',
            field_delimiter=DELIMITER,
            write_disposition='WRITE_TRUNCATE',  # Overwrite the table if it already exists
            autodetect=AUTO_DETECT,
            dag=kwargs['dag'],
        ).execute(context=kwargs)

# Define DAG

with DAG(
    'gcs_to_bigquery_load_all',
    default_args=default_args,
    description='Load all CSV files from GCS bucket to separate BigQuery tables',
    schedule_interval=None,  # Set your preferred schedule interval
    start_date=datetime(2023, 1, 1),
    catchup=False,
    tags=['gcp', 'bigquery', 'gcs'],
) as dag:


    # Task 1: List all files in the GCS bucket

    list_files = GCSListObjectsOperator(
        task_id='list_gcs_files',
        bucket=GCS_BUCKET_NAME,
        prefix='',  # No prefix to list all files in the bucket
    )


    # Task 2: Dynamically create tasks for each file
    create_tasks = PythonOperator(
        task_id='create_gcs_to_bq_tasks',
        python_callable=create_gcs_to_bq_tasks,
        provide_context=True,
    )
    trigger_next_dag = TriggerDagRunOperator(
    task_id='trigger_next_dag',
    trigger_dag_id='create_dim_fact_tables',  # Replace with the ID of the next DAG you want to trigger
    wait_for_completion=False,  # Set to True if you want to wait for DAG completion
        )
    # Define task dependencies
    list_files >> create_tasks >> trigger_next_dag