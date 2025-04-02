CREATE OR REPLACE TABLE calidw.dim_pollutant (
    Pollutant_ID INT64 NOT NULL,
    Pollutant_name STRING,
    AQS_parameter_Code INT64,
    AQS_parameter_Description STRING
);

INSERT INTO calidw.dim_pollutant (Pollutant_ID, Pollutant_name, AQS_parameter_code, AQS_parameter_description)
SELECT
    ROW_NUMBER() OVER () AS Pollutant_ID,
    Pollutant_name,
    AQS_parameter_code,
    AQS_parameter_description
FROM (
    SELECT DISTINCT 'Carbon monoxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.CO_California_2023
    UNION DISTINCT
    SELECT DISTINCT 'Carbon monoxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.CO_California_2024
    UNION DISTINCT
    SELECT DISTINCT 'Carbon monoxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.CO_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT 'Carbon monoxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.CO_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT 'Carbon monoxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.CO_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT 'Carbon monoxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.CO_Texas_2024

    UNION DISTINCT
    SELECT DISTINCT 'Nitrogen dioxide (NO2)' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.NO2_California_2023
    UNION DISTINCT
    SELECT DISTINCT 'Nitrogen dioxide (NO2)' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.NO2_California_2024
    UNION DISTINCT
    SELECT DISTINCT 'Nitrogen dioxide (NO2)' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.NO2_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT 'Nitrogen dioxide (NO2)' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.NO2_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT 'Nitrogen dioxide (NO2)' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.NO2_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT 'Nitrogen dioxide (NO2)' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.NO2_Texas_2024

    UNION DISTINCT
    SELECT DISTINCT 'Ozone' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.Ozone_California_2023
    UNION DISTINCT
    SELECT DISTINCT 'Ozone' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.Ozone_California_2024
    UNION DISTINCT
    SELECT DISTINCT 'Ozone' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.Ozone_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT 'Ozone' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.Ozone_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT 'Ozone' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.Ozone_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT 'Ozone' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.Ozone_Texas_2024

    UNION DISTINCT
    SELECT DISTINCT 'PM10 Total 0-10um STP' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM10_California_2023
    UNION DISTINCT
    SELECT DISTINCT 'PM10 Total 0-10um STP' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM10_California_2024
    UNION DISTINCT
    SELECT DISTINCT 'PM10 Total 0-10um STP' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM10_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT 'PM10 Total 0-10um STP' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM10_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT 'PM10 Total 0-10um STP' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM10_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT 'PM10 Total 0-10um STP' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM10_Texas_2024

    UNION DISTINCT
    SELECT DISTINCT 'PM2.5 - Local Conditions' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM25_California_2023
    UNION DISTINCT
    SELECT DISTINCT 'PM2.5 - Local Conditions' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM25_California_2024
    UNION DISTINCT
    SELECT DISTINCT 'PM2.5 - Local Conditions' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM25_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT 'PM2.5 - Local Conditions' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM25_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT 'PM2.5 - Local Conditions' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM25_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT 'PM2.5 - Local Conditions' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.PM25_Texas_2024

    UNION DISTINCT
    SELECT DISTINCT 'Sulfur dioxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.SO2_California_2023
    UNION DISTINCT
    SELECT DISTINCT 'Sulfur dioxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.SO2_California_2024
    UNION DISTINCT
    SELECT DISTINCT 'Sulfur dioxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.SO2_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT 'Sulfur dioxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.SO2_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT 'Sulfur dioxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.SO2_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT 'Sulfur dioxide' AS Pollutant_name, AQS_Parameter_Code, AQS_Parameter_Description FROM calidw.SO2_Texas_2024
);