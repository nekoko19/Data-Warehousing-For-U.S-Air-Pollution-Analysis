from datetime import datetime
from airflow import DAG
from airflow.providers.google.cloud.operators.bigquery import BigQueryInsertJobOperator
from google.cloud import storage

# Define constants
GCP_PROJECT_ID = 'golden-record-442103-b3'
GCS_BUCKET = 'us-central1-dwh2-25078bb0-bucket'

# SQL file paths in GCS
sql_files = {
    "create_update_dim_date": "dags/SQL/dim_date.sql",
    "create_update_dim_location": "dags/SQL/dim_location.sql",
    "create_update_dim_pollutant": "dags/SQL/dim_pollutant.sql",
    "create_update_fact_pollution": "dags/SQL/fact_pollution.sql",
}

default_args = {
    'owner': 'airflow',
    'depends_on_past': False,
    'email_on_failure': False,
    'email_on_retry': False,
    'retries': 1,
}

# Utility function to fetch SQL content from GCS
def fetch_sql_from_gcs(bucket_name, file_path):
    """
    Fetch SQL content from GCS.
    :param bucket_name: Name of the GCS bucket.
    :param file_path: Path to the SQL file in the bucket.
    :return: SQL content as a string.
    """
    client = storage.Client()
    bucket = client.bucket(bucket_name)
    blob = bucket.blob(file_path)
    return blob.download_as_text()

# Define the DAG
with DAG(
    dag_id='create_dim_fact_tables',
    default_args=default_args,
    description='Create dimension and fact tables in BigQuery using SQL from GCS',
    schedule_interval=None,  # Trigger manually or specify schedule
    start_date=datetime(2023, 1, 1),
    catchup=False,
    tags=['bigquery', 'dim_fact'],
) as dag:

    # Create tasks for each SQL file
    bigquery_tasks = []
    for task_id, gcs_path in sql_files.items():
        # Fetch the SQL content dynamically from GCS
        sql_content = fetch_sql_from_gcs(GCS_BUCKET, gcs_path)

        # Create a task for each SQL query
        task = BigQueryInsertJobOperator(
            task_id=task_id,
            configuration={
                "query": {
                    "query": sql_content,  # Embed the SQL content directly
                    "useLegacySql": False,
                },
            },
            location="us-central1",  # BigQuery location
            project_id=GCP_PROJECT_ID,
        )
        bigquery_tasks.append(task)

# Set task dependencies sequentially
for i in range(1, len(bigquery_tasks)):
    bigquery_tasks[i - 1] >> bigquery_tasks[i]

