# Power BI Measures

This file documents the DAX measures used in the Chicago Crime Analysis Dashboard.

## Total Crimes

```DAX
Total Crimes = COUNTROWS(crime_data_clean)

Total Arrests =
CALCULATE(
    COUNTROWS(crime_data_clean),
    crime_data_clean[arrest_flag] = 1
)

Arrest Rate =
DIVIDE(
    [Total Arrests],
    [Total Crimes],
    0
)

Arrest Rate =
DIVIDE(
    [Total Arrests],
    [Total Crimes],
    0
)

Previous Year Crimes =
CALCULATE(
    [Total Crimes],
    FILTER(
        ALL(crime_data_clean[crime_year]),
        crime_data_clean[crime_year] = MAX(crime_data_clean[crime_year]) - 1
    )
)

Crime Change =
[Total Crimes] - [Previous Year Crimes]

Crime Change % =
DIVIDE(
    [Crime Change],
    [Previous Year Crimes],
    0
)

Most Common Crime =
VAR TopCrime =
    TOPN(
        1,
        SUMMARIZE(
            crime_data_clean,
            crime_data_clean[primary_type],
            "CrimeCount", [Total Crimes]
        ),
        [CrimeCount],
        DESC
    )
RETURN
    MAXX(TopCrime, crime_data_clean[primary_type])

