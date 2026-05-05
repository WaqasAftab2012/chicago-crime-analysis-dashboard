/*
Project: Chicago Crime Analysis Dashboard
File: create_tables.sql

Purpose:
Creates the raw and clean SQL tables used for the Chicago Crime analytics project.

Raw table:
- Stores API data as mostly nvarchar/text fields.
- Used as the landing/staging table from Azure Data Factory.

Clean table:
- Stores cleaned and typed data for Power BI reporting.
*/

------------------------------------------------------------
-- Raw staging table
------------------------------------------------------------

CREATE TABLE dbo.crime_data_raw (
    id NVARCHAR(50),
    case_number NVARCHAR(50),
    [date] NVARCHAR(100),
    block NVARCHAR(255),
    iucr NVARCHAR(50),
    primary_type NVARCHAR(100),
    [description] NVARCHAR(255),
    location_description NVARCHAR(255),
    arrest NVARCHAR(20),
    domestic NVARCHAR(20),
    beat NVARCHAR(20),
    district NVARCHAR(20),
    ward NVARCHAR(20),
    community_area NVARCHAR(20),
    fbi_code NVARCHAR(50),
    x_coordinate NVARCHAR(50),
    y_coordinate NVARCHAR(50),
    [year] NVARCHAR(20),
    updated_on NVARCHAR(100),
    latitude NVARCHAR(50),
    longitude NVARCHAR(50),
    [location] NVARCHAR(255)
);

------------------------------------------------------------
-- Clean reporting table
------------------------------------------------------------

CREATE TABLE dbo.crime_data_clean (
    id BIGINT,
    case_number NVARCHAR(50),
    crime_date DATETIME2,
    primary_type NVARCHAR(100),
    [description] NVARCHAR(255),
    location_description NVARCHAR(255),
    arrest_flag INT,
    domestic_flag INT,
    beat NVARCHAR(20),
    district NVARCHAR(20),
    ward INT,
    community_area INT,
    crime_year INT,
    latitude FLOAT,
    longitude FLOAT
);