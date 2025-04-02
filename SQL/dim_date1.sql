-- Step 1: Create the dim_date1 table
CREATE OR REPLACE TABLE calidw.dim_date1 (
    Date DATE,
    Year INT,
    Month INT,
    DayOfWeek STRING -- Use STRING for day of the week
);

-- Step 2: Insert distinct Date, Year, Month, and DayOfWeek from all source tables
INSERT INTO calidw.dim_date1 (Date, Year, Month, DayOfWeek)
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek -- Extract day of week as full name
FROM calidw.CO_California_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.CO_California_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.NO2_California_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.NO2_California_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.Ozone_California_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.Ozone_California_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM10_California_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM10_California_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM25_California_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM25_California_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.SO2_California_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.SO2_California_2024

SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek 
FROM calidw.CO_Texas_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.CO_Texas_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.NO2_Texas_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.NO2_Texas_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.Ozone_Texas_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.Ozone_Texas_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM10_Texas_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM10_Texas_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM25_Texas_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM25_Texas_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.SO2_Texas_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.SO2_Texas_2024;

INSERT INTO calidw.dim_date1 (Date, Year, Month, DayOfWeek)
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek -- Extract day of week as full name
FROM calidw.CO_Florida_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.CO_Florida_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.NO2_Florida_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.NO2_Florida_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.Ozone_Florida_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.Ozone_Florida_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM10_Florida_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM10_Florida_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM25_Florida_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.PM25_Florida_2024
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.SO2_Florida_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.SO2_Florida_2024;
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.us_public_holidays_2023
UNION DISTINCT
SELECT DISTINCT
    Date,
    EXTRACT(YEAR FROM Date) AS Year,
    EXTRACT(MONTH FROM Date) AS Month,
    FORMAT_TIMESTAMP('%A', TIMESTAMP(Date)) AS DayOfWeek
FROM calidw.us_public_holidays_2024;

-- Step 3: Add the Is_Holiday column
ALTER TABLE calidw.dim_date1
ADD COLUMN Is_Holiday BOOL;

-- Step 4: Update the Is_Holiday column based on holiday data
UPDATE calidw.dim_date1 d
SET Is_Holiday = TRUE
WHERE EXISTS (
    SELECT 1
    FROM (
        SELECT Date 
        FROM calidw.us_public_holidays_2023
        UNION DISTINCT
        SELECT Date 
        FROM calidw.us_public_holidays_2024
    ) h
    WHERE d.Date = h.Date
);

-- Step 5: Set remaining dates to FALSE in Is_Holiday column
UPDATE calidw.dim_date1
SET Is_Holiday = FALSE
WHERE Is_Holiday IS NULL;

-- Step 6: Add the Season column
ALTER TABLE calidw.dim_date1
ADD COLUMN Season STRING;

-- Step 7: Update the Season column based on the Month
UPDATE calidw.dim_date1
SET Season = CASE 
    WHEN Month IN (12, 1, 2) THEN 'Winter'
    WHEN Month IN (3, 4, 5) THEN 'Spring'
    WHEN Month IN (6, 7, 8) THEN 'Summer'
    WHEN Month IN (9, 10, 11) THEN 'Fall'
    ELSE 'Unknown' -- In case of unexpected values
END
WHERE Month IS NOT NULL; -- Ensure the WHERE clause applies to all valid rows