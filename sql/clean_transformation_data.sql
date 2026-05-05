/*
Project: Chicago Crime Analysis Dashboard
File: clean_transform_data.sql

Purpose:
Transforms raw Chicago crime API data into a clean reporting table for Power BI.

Main cleaning steps:
- Converts id from text to BIGINT
- Converts date from text to DATETIME2
- Converts arrest/domestic true-false values into 1/0 flags
- Converts year, ward, and community area into numeric fields
- Converts latitude and longitude into float values
*/

------------------------------------------------------------
-- Clear existing clean table before reload
------------------------------------------------------------

TRUNCATE TABLE dbo.crime_data_clean;

------------------------------------------------------------
-- Insert cleaned and transformed records
------------------------------------------------------------

INSERT INTO dbo.crime_data_clean (
    id,
    case_number,
    crime_date,
    primary_type,
    [description],
    location_description,
    arrest_flag,
    domestic_flag,
    beat,
    district,
    ward,
    community_area,
    crime_year,
    latitude,
    longitude
)
SELECT
    TRY_CONVERT(BIGINT, id) AS id,
    case_number,
    TRY_CONVERT(DATETIME2, [date]) AS crime_date,
    primary_type,
    [description],
    location_description,

    CASE
        WHEN LOWER(arrest) = 'true' THEN 1
        WHEN LOWER(arrest) = 'false' THEN 0
        ELSE NULL
    END AS arrest_flag,

    CASE
        WHEN LOWER(domestic) = 'true' THEN 1
        WHEN LOWER(domestic) = 'false' THEN 0
        ELSE NULL
    END AS domestic_flag,

    beat,
    district,
    TRY_CONVERT(INT, ward) AS ward,
    TRY_CONVERT(INT, community_area) AS community_area,
    TRY_CONVERT(INT, [year]) AS crime_year,
    TRY_CONVERT(FLOAT, latitude) AS latitude,
    TRY_CONVERT(FLOAT, longitude) AS longitude

FROM dbo.crime_data_raw
WHERE TRY_CONVERT(BIGINT, id) IS NOT NULL;