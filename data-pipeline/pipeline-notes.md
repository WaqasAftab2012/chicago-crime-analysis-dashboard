# Data Pipeline Notes

## Project Overview

This project uses a simple cloud data pipeline to extract Chicago crime data from a public API, load the raw data into Azure SQL, clean and transform the data using SQL, and visualize the results in Power BI.

The goal of the project is to demonstrate an end-to-end analytics workflow using:

- Public API data source
- Azure Data Factory
- Azure SQL Database
- SQL transformation logic
- Power BI dashboard reporting

## Data Source

The dataset used in this project is the Chicago Crime public dataset from the City of Chicago open data portal.

The pipeline pulls crime records by year and loads them into a raw SQL table.

## Pipeline Architecture

The data flow is:

City of Chicago Crime API  
→ Azure Data Factory REST dataset  
→ Azure Blob / staging process  
→ Azure SQL raw table  
→ SQL clean transformation table  
→ Power BI dashboard

## Azure Data Factory Process

Azure Data Factory was used to create a pipeline that loops through multiple crime years and loads records into Azure SQL.

The pipeline uses a ForEach activity to process multiple years, including:

- 2020
- 2021
- 2022
- 2023
- 2024
- 2025

Each year was loaded separately to avoid API row limit issues and to make the ingestion process easier to validate.

## Raw Table

The raw table stores API data mostly as text/nvarchar values. This is common in staging tables because API data often arrives as strings before it is cleaned.

The raw table was used as the landing area before applying business-friendly transformations.

## Clean Table

A clean table was created from the raw table to prepare the data for reporting.

Key transformations included:

- Converting date text into a datetime column
- Converting arrest values into an integer flag
- Converting domestic values into an integer flag
- Converting year, ward, and community area into numeric fields
- Converting latitude and longitude into numeric fields
- Removing fields not needed for the dashboard
- Creating a cleaner structure for Power BI reporting

## Power BI Model

Power BI was connected to the cleaned SQL table.

The dashboard includes:

- Total Crimes
- Total Arrests
- Arrest Rate
- Domestic Crime Rate
- Most Common Crime
- Total Crimes by Type
- Total Crimes by Crime Year
- Year-over-Year Crime Change %
- Top Arrest Categories
- Domestic vs Non-Domestic Crimes
- Crime Year slicer
- District slicer

## Data Validation

Validation was performed in Azure SQL using row counts, year-level counts, and checks against the clean table.

Examples of validation included:

- Confirming total raw rows loaded
- Confirming total clean rows loaded
- Confirming records by year
- Checking domestic and arrest flag values
- Checking for null or invalid date values

## Final Result

The final Power BI dashboard provides an interactive view of Chicago crime trends by year, crime type, arrest activity, domestic status, and district.

This project demonstrates practical skills in cloud data ingestion, SQL transformation, data validation, and business intelligence reporting.