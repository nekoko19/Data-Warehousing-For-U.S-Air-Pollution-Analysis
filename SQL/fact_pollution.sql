-- Create `fact_pollution` table
CREATE OR REPLACE TABLE calidw.fact_pollution (
    Fact_ID INT64 NOT NULL,
    Date DATE,
    Location_ID INT64,
    Pollutant_ID INT64,
    Measurement_type STRING,
    Value FLOAT64,
    Units STRING,
    Daily_AQI_value INT64
);

-- Populate `fact_pollution` with data from `cali23_*` tables
INSERT INTO calidw.fact_pollution (Fact_ID, Date, Location_ID, Pollutant_ID, Measurement_type, Value, Units, Daily_AQI_value)
WITH CombinedPollutantData AS (
    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        c.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        c.`Daily_Max_8-hour_Concentration` AS Value,
        c.Units,
        CAST(c.Daily_AQI_Value AS INT64) AS Daily_AQI_value -- Cast to INT64 -- Cast to INT64
    FROM calidw.CO_California_2023 c
    JOIN calidw.dim_date1 d ON c.Date = d.Date
    JOIN calidw.dim_location l ON c.State = l.State AND c.County = l.County AND c.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Carbon monoxide'
    
    UNION DISTINCT

    
    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        n.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        n.`Daily_Max_1-hour_Concentration` AS Value,
        n.Units,
        CAST(n.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.NO2_California_2023 n
    JOIN calidw.dim_date1 d ON n.Date = d.Date
    JOIN calidw.dim_location l ON n.State = l.State AND n.County = l.County AND n.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Nitrogen dioxide (NO2)'
    
    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        o.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        o.`Daily_Max_8-hour_Concentration` AS Value,
        o.Units,
        CAST(o.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.Ozone_California_2023 o
    JOIN calidw.dim_date1 d ON o.Date = d.Date
    JOIN calidw.dim_location l ON o.State = l.State AND o.County = l.County AND o.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Ozone'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p.Date,
        l.Location_ID,
        p2.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p.`Daily_Mean_Concentration` AS Value,
        p.Units,
        CAST(p.Daily_AQI_Value AS INT64)
    FROM calidw.PM10_California_2023 p
    JOIN calidw.dim_date1 d ON p.Date = d.Date
    JOIN calidw.dim_location l ON p.State = l.State AND p.County = l.County AND p.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p2 ON p2.Pollutant_name = 'PM10 Total 0-10um STP'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p2.Date,
        l.Location_ID,
        p3.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p2.`Daily_Mean_Concentration` AS Value,
        p2.Units,
        CAST(p2.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.PM25_California_2023 p2
    JOIN calidw.dim_date1 d ON p2.Date = d.Date
    JOIN calidw.dim_location l ON p2.State = l.State AND p2.County = l.County AND p2.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p3 ON p3.Pollutant_name = 'PM2.5 - Local Conditions'

    UNION DISTINCT

    SELECT                                                                                  
        ROW_NUMBER() OVER () AS Fact_ID,
        s.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        s.`Daily_Max_1-hour_Concentration` AS Value,
        s.Units,
        CAST(s.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.SO2_California_2023 s
    JOIN calidw.dim_date1 d ON s.Date = d.Date
    JOIN calidw.dim_location l ON s.State = l.State AND s.County = l.County AND s.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Sulfur dioxide'

    UNION DISTINCT
                                                                                                            -- California 2024
    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        c.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        c.`Daily_Max_8-hour_Concentration` AS Value,
        c.Units,
        CAST(c.Daily_AQI_Value AS INT64) AS Daily_AQI_value -- Cast to INT64
    FROM calidw.CO_California_2024 c
    JOIN calidw.dim_date1 d ON c.Date = d.Date
    JOIN calidw.dim_location l ON c.State = l.State AND c.County = l.County AND c.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Carbon monoxide'
    
    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        n.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        n.`Daily_Max_1-hour_Concentration` AS Value,
        n.Units,
        CAST(n.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.NO2_California_2024 n
    JOIN calidw.dim_date1 d ON n.Date = d.Date
    JOIN calidw.dim_location l ON n.State = l.State AND n.County = l.County AND n.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Nitrogen dioxide (NO2)'
    
    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        o.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        o.`Daily_Max_8-hour_Concentration` AS Value,
        o.Units,
        CAST(o.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.Ozone_California_2024 o
    JOIN calidw.dim_date1 d ON o.Date = d.Date
    JOIN calidw.dim_location l ON o.State = l.State AND o.County = l.County AND o.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Ozone'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p.Date,
        l.Location_ID,
        p2.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p.`Daily_Mean_Concentration` AS Value,
        p.Units,
        CAST(p.Daily_AQI_Value AS INT64)
    FROM calidw.PM10_California_2024 p
    JOIN calidw.dim_date1 d ON p.Date = d.Date
    JOIN calidw.dim_location l ON p.State = l.State AND p.County = l.County AND p.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p2 ON p2.Pollutant_name = 'PM10 Total 0-10um STP'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p2.Date,
        l.Location_ID,
        p3.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p2.`Daily_Mean_Concentration` AS Value,
        p2.Units,
        CAST(p2.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.PM25_California_2024 p2
    JOIN calidw.dim_date1 d ON p2.Date = d.Date
    JOIN calidw.dim_location l ON p2.State = l.State AND p2.County = l.County AND p2.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p3 ON p3.Pollutant_name = 'PM2.5 - Local Conditions'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        s.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        s.`Daily_Max_1-hour_Concentration` AS Value,
        s.Units,
        CAST(s.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.SO2_California_2024 s
    JOIN calidw.dim_date1 d ON s.Date = d.Date
    JOIN calidw.dim_location l ON s.State = l.State AND s.County = l.County AND s.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Sulfur dioxide'

    UNION DISTINCT                                                                                                            --Texas 2023

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        c.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        c.`Daily_Max_8-hour_Concentration` AS Value,
        c.Units,
        CAST(c.Daily_AQI_Value AS INT64) AS Daily_AQI_value -- Cast to INT64
    FROM calidw.CO_Texas_2023 c
    JOIN calidw.dim_date1 d ON c.Date = d.Date
    JOIN calidw.dim_location l ON c.State = l.State AND c.County = l.County AND c.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Carbon monoxide'
    
    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        n.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        n.`Daily_Max_1-hour_Concentration` AS Value,
        n.Units,
        CAST(n.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.NO2_Texas_2023 n
    JOIN calidw.dim_date1 d ON n.Date = d.Date
    JOIN calidw.dim_location l ON n.State = l.State AND n.County = l.County AND n.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Nitrogen dioxide (NO2)'
    
    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        o.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        o.`Daily_Max_8-hour_Concentration` AS Value,
        o.Units,
        CAST(o.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.Ozone_Texas_2023 o
    JOIN calidw.dim_date1 d ON o.Date = d.Date
    JOIN calidw.dim_location l ON o.State = l.State AND o.County = l.County AND o.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Ozone'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p.Date,
        l.Location_ID,
        p2.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p.`Daily_Mean_Concentration` AS Value,
        p.Units,
        CAST(p.Daily_AQI_Value AS INT64)
    FROM calidw.PM10_Texas_2023 p
    JOIN calidw.dim_date1 d ON p.Date = d.Date
    JOIN calidw.dim_location l ON p.State = l.State AND p.County = l.County AND p.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p2 ON p2.Pollutant_name = 'PM10 Total 0-10um STP'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p2.Date,
        l.Location_ID,
        p3.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p2.`Daily_Mean_Concentration` AS Value,
        p2.Units,
        CAST(p2.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.PM25_Texas_2023 p2
    JOIN calidw.dim_date1 d ON p2.Date = d.Date
    JOIN calidw.dim_location l ON p2.State = l.State AND p2.County = l.County AND p2.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p3 ON p3.Pollutant_name = 'PM2.5 - Local Conditions'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        s.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        s.`Daily_Max_1-hour_Concentration` AS Value,
        s.Units,
        CAST(s.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.SO2_Texas_2023 s
    JOIN calidw.dim_date1 d ON s.Date = d.Date
    JOIN calidw.dim_location l ON s.State = l.State AND s.County = l.County AND s.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Sulfur dioxide'

    UNION DISTINCT
                                                                                                                -- Texas 2024
    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        c.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        c.`Daily_Max_8-hour_Concentration` AS Value,
        c.Units,
        CAST(c.Daily_AQI_Value AS INT64) AS Daily_AQI_value -- Cast to INT64
    FROM calidw.CO_Texas_2024 c
    JOIN calidw.dim_date1 d ON c.Date = d.Date
    JOIN calidw.dim_location l ON c.State = l.State AND c.County = l.County AND c.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Carbon monoxide'
    
    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        n.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        n.`Daily_Max_1-hour_Concentration` AS Value,
        n.Units,
        CAST(n.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.NO2_Texas_2024 n
    JOIN calidw.dim_date1 d ON n.Date = d.Date
    JOIN calidw.dim_location l ON n.State = l.State AND n.County = l.County AND n.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Nitrogen dioxide (NO2)'
    
    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        o.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        o.`Daily_Max_8-hour_Concentration` AS Value,
        o.Units,
        CAST(o.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.Ozone_Texas_2024 o
    JOIN calidw.dim_date1 d ON o.Date = d.Date
    JOIN calidw.dim_location l ON o.State = l.State AND o.County = l.County AND o.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Ozone'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p.Date,
        l.Location_ID,
        p2.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p.`Daily_Mean_Concentration` AS Value,
        p.Units,
        CAST(p.Daily_AQI_Value AS INT64)
    FROM calidw.PM10_Texas_2024 p
    JOIN calidw.dim_date1 d ON p.Date = d.Date
    JOIN calidw.dim_location l ON p.State = l.State AND p.County = l.County AND p.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p2 ON p2.Pollutant_name = 'PM10 Total 0-10um STP'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p2.Date,
        l.Location_ID,
        p3.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p2.`Daily_Mean_Concentration` AS Value,
        p2.Units,
        CAST(p2.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.PM25_Texas_2024 p2
    JOIN calidw.dim_date1 d ON p2.Date = d.Date
    JOIN calidw.dim_location l ON p2.State = l.State AND p2.County = l.County AND p2.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p3 ON p3.Pollutant_name = 'PM2.5 - Local Conditions'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        s.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        s.`Daily_Max_1-hour_Concentration` AS Value,
        s.Units,
        CAST(s.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.SO2_Texas_2024 s
    JOIN calidw.dim_date1 d ON s.Date = d.Date
    JOIN calidw.dim_location l ON s.State = l.State AND s.County = l.County AND s.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Sulfur dioxide'

    UNION DISTINCT
                                                                                                                -- Florida 2023
    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        c.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        c.`Daily_Max_8-hour_Concentration` AS Value,
        c.Units,
        CAST(c.Daily_AQI_Value AS INT64) AS Daily_AQI_value -- Cast to INT64
    FROM calidw.CO_Florida_2023 c
    JOIN calidw.dim_date1 d ON c.Date = d.Date
    JOIN calidw.dim_location l ON c.State = l.State AND c.County = l.County AND c.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Carbon monoxide'
    
    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        n.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        n.`Daily_Max_1-hour_Concentration` AS Value,
        n.Units,
        CAST(n.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.NO2_Florida_2023 n
    JOIN calidw.dim_date1 d ON n.Date = d.Date
    JOIN calidw.dim_location l ON n.State = l.State AND n.County = l.County AND n.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Nitrogen dioxide (NO2)'
    
    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        o.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        o.`Daily_Max_8-hour_Concentration` AS Value,
        o.Units,
        CAST(o.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.Ozone_Florida_2023 o
    JOIN calidw.dim_date1 d ON o.Date = d.Date
    JOIN calidw.dim_location l ON o.State = l.State AND o.County = l.County AND o.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Ozone'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p.Date,
        l.Location_ID,
        p2.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p.`Daily_Mean_Concentration` AS Value,
        p.Units,
        CAST(p.Daily_AQI_Value AS INT64)
    FROM calidw.PM10_Florida_2023 p
    JOIN calidw.dim_date1 d ON p.Date = d.Date
    JOIN calidw.dim_location l ON p.State = l.State AND p.County = l.County AND p.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p2 ON p2.Pollutant_name = 'PM10 Total 0-10um STP'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p2.Date,
        l.Location_ID,
        p3.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p2.`Daily_Mean_Concentration` AS Value,
        p2.Units,
        CAST(p2.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.PM25_Florida_2023 p2
    JOIN calidw.dim_date1 d ON p2.Date = d.Date
    JOIN calidw.dim_location l ON p2.State = l.State AND p2.County = l.County AND p2.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p3 ON p3.Pollutant_name = 'PM2.5 - Local Conditions'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        s.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        s.`Daily_Max_1-hour_Concentration` AS Value,
        s.Units,
        CAST(s.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.SO2_Florida_2023 s
    JOIN calidw.dim_date1 d ON s.Date = d.Date
    JOIN calidw.dim_location l ON s.State = l.State AND s.County = l.County AND s.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Sulfur dioxide'

    UNION DISTINCT
                                                                                                                -- Florida 2024
    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        c.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        c.`Daily_Max_8-hour_Concentration` AS Value,
        c.Units,
        CAST(c.Daily_AQI_Value AS INT64) AS Daily_AQI_value -- Cast to INT64
    FROM calidw.CO_Florida_2024 c
    JOIN calidw.dim_date1 d ON c.Date = d.Date
    JOIN calidw.dim_location l ON c.State = l.State AND c.County = l.County AND c.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Carbon monoxide'
    
    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        n.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        n.`Daily_Max_1-hour_Concentration` AS Value,
        n.Units,
        CAST(n.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.NO2_Florida_2024 n
    JOIN calidw.dim_date1 d ON n.Date = d.Date
    JOIN calidw.dim_location l ON n.State = l.State AND n.County = l.County AND n.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Nitrogen dioxide (NO2)'
    
    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        o.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_8-hour_Concentration' AS Measurement_type,
        o.`Daily_Max_8-hour_Concentration` AS Value,
        o.Units,
        CAST(o.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.Ozone_Florida_2024 o
    JOIN calidw.dim_date1 d ON o.Date = d.Date
    JOIN calidw.dim_location l ON o.State = l.State AND o.County = l.County AND o.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Ozone'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p.Date,
        l.Location_ID,
        p2.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p.`Daily_Mean_Concentration` AS Value,
        p.Units,
        CAST(p.Daily_AQI_Value AS INT64)
    FROM calidw.PM10_Florida_2024 p
    JOIN calidw.dim_date1 d ON p.Date = d.Date
    JOIN calidw.dim_location l ON p.State = l.State AND p.County = l.County AND p.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p2 ON p2.Pollutant_name = 'PM10 Total 0-10um STP'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        p2.Date,
        l.Location_ID,
        p3.Pollutant_ID,
        'Daily_Mean_Concentration' AS Measurement_type,
        p2.`Daily_Mean_Concentration` AS Value,
        p2.Units,
        CAST(p2.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.PM25_Florida_2024 p2
    JOIN calidw.dim_date1 d ON p2.Date = d.Date
    JOIN calidw.dim_location l ON p2.State = l.State AND p2.County = l.County AND p2.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p3 ON p3.Pollutant_name = 'PM2.5 - Local Conditions'

    UNION DISTINCT

    SELECT 
        ROW_NUMBER() OVER () AS Fact_ID,
        s.Date,
        l.Location_ID,
        p.Pollutant_ID,
        'Daily_Max_1-hour_Concentration' AS Measurement_type,
        s.`Daily_Max_1-hour_Concentration` AS Value,
        s.Units,
        CAST(s.Daily_AQI_Value AS INT64) AS Daily_AQI_value
    FROM calidw.SO2_Florida_2024 s
    JOIN calidw.dim_date1 d ON s.Date = d.Date
    JOIN calidw.dim_location l ON s.State = l.State AND s.County = l.County AND s.CBSA_Name = l.CBSA_Name
    JOIN calidw.dim_pollutant p ON p.Pollutant_name = 'Sulfur dioxide'
)

SELECT * FROM CombinedPollutantData;
