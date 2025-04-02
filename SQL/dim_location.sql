CREATE OR REPLACE TABLE calidw.dim_location (
    Location_ID INT64 NOT NULL,
    State STRING,
    County STRING,
    CBSA_name STRING
);

--- Populate `dim_location` with a generated Location_ID
INSERT INTO calidw.dim_location (Location_ID, State, County, CBSA_name)
SELECT 
    ROW_NUMBER() OVER () AS Location_ID,
    State,
    County,
    CBSA_Name
FROM (
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.CO_California_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.NO2_California_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.Ozone_California_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM10_California_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM25_California_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.SO2_California_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.CO_California_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.NO2_California_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.Ozone_California_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM10_California_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM25_California_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.SO2_California_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.CO_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.NO2_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.Ozone_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM10_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM25_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.SO2_Florida_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.CO_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.NO2_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.Ozone_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM10_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM25_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.SO2_Florida_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.CO_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.NO2_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.Ozone_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM10_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM25_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.SO2_Texas_2023
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.CO_Texas_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.NO2_Texas_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.Ozone_Texas_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM10_Texas_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.PM25_Texas_2024
    UNION DISTINCT
    SELECT DISTINCT State, County, CBSA_Name FROM calidw.SO2_Texas_2024
);
