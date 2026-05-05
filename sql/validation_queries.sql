/*
Project: Chicago Crime Analysis Dashboard
File: validation_queries.sql

Purpose:
Validation queries used to confirm that data was loaded, cleaned, and ready for Power BI reporting.
*/

------------------------------------------------------------
-- 1. Check total raw row count
------------------------------------------------------------

SELECT COUNT(*) AS raw_rows
FROM dbo.crime_data_raw;

------------------------------------------------------------
-- 2. Check total clean row count
------------------------------------------------------------

SELECT COUNT(*) AS clean_rows
FROM dbo.crime_data_clean;

------------------------------------------------------------
-- 3. Check clean rows by year
------------------------------------------------------------

SELECT
    crime_year,
    COUNT(*) AS total_rows
FROM dbo.crime_data_clean
GROUP BY crime_year
ORDER BY crime_year;

------------------------------------------------------------
-- 4. Check raw rows by year before cleaning
------------------------------------------------------------

SELECT
    YEAR(TRY_CONVERT(DATETIME2, [date])) AS crime_year,
    COUNT(*) AS total_rows
FROM dbo.crime_data_raw
GROUP BY YEAR(TRY_CONVERT(DATETIME2, [date]))
ORDER BY crime_year;

------------------------------------------------------------
-- 5. Check arrest flag distribution
------------------------------------------------------------

SELECT
    arrest_flag,
    COUNT(*) AS total_rows
FROM dbo.crime_data_clean
GROUP BY arrest_flag
ORDER BY arrest_flag;

------------------------------------------------------------
-- 6. Check domestic flag distribution
------------------------------------------------------------

SELECT
    domestic_flag,
    COUNT(*) AS total_rows
FROM dbo.crime_data_clean
GROUP BY domestic_flag
ORDER BY domestic_flag;

------------------------------------------------------------
-- 7. Check top crime categories
------------------------------------------------------------

SELECT TOP 10
    primary_type,
    COUNT(*) AS total_crimes
FROM dbo.crime_data_clean
GROUP BY primary_type
ORDER BY total_crimes DESC;

------------------------------------------------------------
-- 8. Check top arrest categories
------------------------------------------------------------

SELECT TOP 10
    primary_type,
    COUNT(*) AS total_arrests
FROM dbo.crime_data_clean
WHERE arrest_flag = 1
GROUP BY primary_type
ORDER BY total_arrests DESC;

------------------------------------------------------------
-- 9. Check records with missing dates
------------------------------------------------------------

SELECT COUNT(*) AS missing_crime_dates
FROM dbo.crime_data_clean
WHERE crime_date IS NULL;

------------------------------------------------------------
-- 10. Check records with missing latitude or longitude
------------------------------------------------------------

SELECT COUNT(*) AS missing_location_values
FROM dbo.crime_data_clean
WHERE latitude IS NULL
   OR longitude IS NULL;

------------------------------------------------------------
-- 11. Check district-level crime count
------------------------------------------------------------

SELECT
    district,
    COUNT(*) AS total_crimes
FROM dbo.crime_data_clean
GROUP BY district
ORDER BY total_crimes DESC;