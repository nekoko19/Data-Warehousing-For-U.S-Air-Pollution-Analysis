from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime, timedelta
from google.cloud import pubsub_v1
import requests
import pandas as pd
from google.cloud import storage

# Constants
HOLIDAY_BASE_URL = "https://date.nager.at/api/v3/PublicHolidays"
YEARS = [2023, 2024]
GCS_BUCKET = "democloud12"
PROJECT_ID = "golden-record-442103-b3"
TOPIC_NAME = "data-crawling-trigger"

default_args = {
    "owner": "airflow",
    "depends_on_past": False,
    "email_on_failure": False,
    "email_on_retry": False,
    "retries": 1,
    "retry_delay": timedelta(minutes=5),
}


# Function to create Pub/Sub topic if it doesn't exist
def create_pubsub_topic(project_id, topic_name):
    """Create a Pub/Sub topic if it doesn't exist."""
    publisher = pubsub_v1.PublisherClient()
    topic_path = publisher.topic_path(project_id, topic_name)

    try:
        publisher.get_topic(request={"topic": topic_path})
        print(f"Topic '{topic_name}' already exists.")
    except Exception as e:
        if "NOT_FOUND" in str(e):
            publisher.create_topic(request={"name": topic_path})
            print(f"Topic created: {topic_path}")
        else:
            raise


# Function to fetch and save holiday data to GCS
def fetch_and_save_holidays_to_gcs(bucket_name, year):
    url = f"{HOLIDAY_BASE_URL}/{year}/US"
    try:
        response = requests.get(url)
        response.raise_for_status()
        holidays = response.json()

        if holidays:
            df = pd.DataFrame(holidays)
            filename = f"us_public_holidays_{year}.csv"

            # Upload to GCS
            client = storage.Client()
            bucket = client.bucket(bucket_name)
            blob = bucket.blob(f"holiday_data/{filename}")
            blob.upload_from_string(df.to_csv(index=False), content_type="text/csv")

            print(f"Saved to GCS: holiday_data/{filename}")
        else:
            print(f"No holiday data available for {year}.")
    except Exception as e:
        print(f"Error fetching holidays for {year}: {e}")


# Function to trigger holiday data fetching
def trigger_holiday_crawling(**kwargs):
    for year in YEARS:
        fetch_and_save_holidays_to_gcs(bucket_name=GCS_BUCKET, year=year)


# Define the DAG
with DAG(
    dag_id="holiday_data_pipeline",
    default_args=default_args,
    description="Fetch holiday data via API, create Pub/Sub topic, and store data in GCS",
    schedule_interval=None,  # Trigger manually or on demand
    start_date=datetime(2023, 1, 1),
    catchup=False,
) as dag:

    # Task to create Pub/Sub topic
    create_topic_task = PythonOperator(
        task_id="create_pubsub_topic",
        python_callable=create_pubsub_topic,
        op_kwargs={
            "project_id": PROJECT_ID,
            "topic_name": TOPIC_NAME,
        },
    )

    # PythonOperator to fetch and save holiday data
    fetch_holidays_task = PythonOperator(
        task_id="fetch_holidays_data",
        python_callable=trigger_holiday_crawling,
        provide_context=True,
    )

    # Define task dependencies
    create_topic_task >> fetch_holidays_task
