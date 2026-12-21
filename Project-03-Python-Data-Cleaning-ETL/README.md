# Airbnb NYC Data Cleaning, EDA & ETL Pipeline

## Project Overview
Built an end-to-end Python ETL pipeline to clean, validate, analyze, and load New York City Airbnb listing data into MySQL.

The project transformed 30,067 listings across 90 original columns into a structured dataset containing 20 selected reporting columns.

**Dataset:** Inside Airbnb – New York City  
**Scrape Date:** December 1, 2026

## Tools & Technologies
- Python, Pandas, NumPy
- Matplotlib, Seaborn
- SQLAlchemy, PyMySQL
- MySQL, MySQL Workbench
- Jupyter Notebook

## Project Workflow

1. **Data Profiling:** Examined the original dataset's structure, data types, and missing values.
2. **Data Cleaning:** Removed 11 entirely empty columns, selected 20 relevant fields, checked duplicates, converted data types, and handled missing values.
3. **Outlier Analysis:** Identified potential price outliers using the IQR method. Inspected rather than automatically deleting them.
4. **Data Validation:** Implemented six automated checks covering unique IDs, positive prices, room types, availability, capacity, and NYC coordinates.
5. **Exploratory Analysis:** Analyzed listings by neighbourhood, room type, host status, and availability.
6. **ETL & MySQL:** Loaded the cleaned dataset into MySQL using SQLAlchemy and PyMySQL and verified the row counts.

## Key Results

| Metric | Result |
|---|---:|
| Original Listings | 30,067 |
| Original Columns | 90 |
| Selected Reporting Columns | 20 |
| Empty Columns Removed | 11 |
| Missing Prices | 10,523 (35%) |
| Potential Price Outliers | 2,046 |
| Automated Validation Checks | 6/6 Passed |
| Records Loaded into MySQL | 30,067 |

## Key Findings
- Bedford-Stuyvesant had the highest listing count among the neighbourhoods examined (1,985).
- Hotel rooms had the highest average price ($1,130.76, across 321 priced listings).
- Shared rooms had the lowest average price ($185.41, across 149 priced listings).
- Hotel rooms recorded the highest average availability at 282.94 days.

Price findings apply only to listings with available prices. Potential outliers were retained after inspection.

## Data Quality Decisions
- Missing prices were retained as NULL rather than replaced with zero.
- No rows were removed because no duplicate listing IDs were found.
- Potential price outliers were flagged and inspected, not automatically deleted.
- All six automated validation checks passed.

## ETL Verification
The cleaned dataset was loaded into the MySQL `airbnb_nyc_db` database.

- DataFrame row count: 30,067
- MySQL row count: 30,067
- ETL row-count reconciliation: Passed

## Project Files
- `Airbnb_Data_Cleaning_EDA.ipynb` – Python data cleaning, EDA, validation, and ETL notebook.
- `listings_cleaned.csv` – Cleaned dataset.
- `airbnb_analysis_queries.sql` – SQL analysis queries.
- `Project_Summary.txt` – Detailed project documentation.
- `Project_Summary_Short.txt` – Short project summary.

## Dataset Source
The original raw dataset is from [Inside Airbnb](https://insideairbnb.com/get-the-data/). It is not included in this repository because of its large file size.

## Project Outcome
Demonstrated a complete data preparation and ETL workflow, from profiling and cleaning a real-world dataset to validating it, performing exploratory analysis, and loading it into MySQL.
