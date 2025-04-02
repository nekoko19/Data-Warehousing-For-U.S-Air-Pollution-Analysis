CREATE OR REPLACE TABLE calidw.dim_date1 AS

SELECT
    DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek,
    CASE
        WHEN Date IN (
            SELECT Date FROM calidw.us_public_holidays_2023
            UNION DISTINCT
            SELECT Date FROM calidw.us_public_holidays_2024
        ) THEN TRUE
        ELSE FALSE
    END AS Is_Holiday,
    CASE
        WHEN EXTRACT(MONTH FROM Date) IN (12, 1, 2) THEN 'Winter'
        WHEN EXTRACT(MONTH FROM Date) IN (3, 4, 5) THEN 'Spring'
        WHEN EXTRACT(MONTH FROM Date) IN (6, 7, 8) THEN 'Summer'
        WHEN EXTRACT(MONTH FROM Date) IN (9, 10, 11) THEN 'Fall'
        ELSE 'Unknown'
    END AS Season
FROM (
    SELECT Date FROM calidw.CO_California_2023
    UNION DISTINCT SELECT Date FROM calidw.CO_California_2024
    UNION DISTINCT SELECT Date FROM calidw.NO2_California_2023
    UNION DISTINCT SELECT Date FROM calidw.NO2_California_2024
    UNION DISTINCT SELECT Date FROM calidw.Ozone_California_2023
    UNION DISTINCT SELECT Date FROM calidw.Ozone_California_2024
    UNION DISTINCT SELECT Date FROM calidw.PM10_California_2023
    UNION DISTINCT SELECT Date FROM calidw.PM10_California_2024
    UNION DISTINCT SELECT Date FROM calidw.PM25_California_2023
    UNION DISTINCT SELECT Date FROM calidw.PM25_California_2024
    UNION DISTINCT SELECT Date FROM calidw.SO2_California_2023
    UNION DISTINCT SELECT Date FROM calidw.SO2_California_2024
    UNION DISTINCT SELECT Date FROM calidw.CO_Texas_2023
    UNION DISTINCT SELECT Date FROM calidw.CO_Texas_2024
    UNION DISTINCT SELECT Date FROM calidw.NO2_Texas_2023
    UNION DISTINCT SELECT Date FROM calidw.NO2_Texas_2024
    UNION DISTINCT SELECT Date FROM calidw.Ozone_Texas_2023
    UNION DISTINCT SELECT Date FROM calidw.Ozone_Texas_2024
    UNION DISTINCT SELECT Date FROM calidw.PM10_Texas_2023
    UNION DISTINCT SELECT Date FROM calidw.PM10_Texas_2024
    UNION DISTINCT SELECT Date FROM calidw.PM25_Texas_2023
    UNION DISTINCT SELECT Date FROM calidw.PM25_Texas_2024
    UNION DISTINCT SELECT Date FROM calidw.SO2_Texas_2023
    UNION DISTINCT SELECT Date FROM calidw.SO2_Texas_2024
    UNION DISTINCT SELECT Date FROM calidw.CO_Florida_2023
    UNION DISTINCT SELECT Date FROM calidw.CO_Florida_2024
    UNION DISTINCT SELECT Date FROM calidw.NO2_Florida_2023
    UNION DISTINCT SELECT Date FROM calidw.NO2_Florida_2024
    UNION DISTINCT SELECT Date FROM calidw.Ozone_Florida_2023
    UNION DISTINCT SELECT Date FROM calidw.Ozone_Florida_2024
    UNION DISTINCT SELECT Date FROM calidw.PM10_Florida_2023
    UNION DISTINCT SELECT Date FROM calidw.PM10_Florida_2024
    UNION DISTINCT SELECT Date FROM calidw.PM25_Florida_2023
    UNION DISTINCT SELECT Date FROM calidw.PM25_Florida_2024
    UNION DISTINCT SELECT Date FROM calidw.SO2_Florida_2023
    UNION DISTINCT SELECT Date FROM calidw.SO2_Florida_2024
    UNION DISTINCT SELECT Date FROM calidw.us_public_holidays_2023
    UNION DISTINCT SELECT Date FROM calidw.us_public_holidays_2024
);
