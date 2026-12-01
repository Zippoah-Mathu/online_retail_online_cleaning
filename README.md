# Online Retail II — BigQuery SQL Data Cleaning

## Overview
This project investigates and cleans the Online Retail II transaction dataset using Google BigQuery SQL.

## Tools
- Google BigQuery
- SQL
- GitHub

## Dataset
The source data contains Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer ID, and Country. Obtain the dataset from its authorized source and follow its license/terms. Do not upload the raw CSV to a public repository unless redistribution is permitted.

## Setup
1. Create a BigQuery dataset named `online_retail`.
2. Upload the CSV as a table named `retail_raw`.
3. Replace `YOUR_PROJECT_ID` in each SQL file with your Google Cloud project ID.
4. Run scripts in numerical order.
5. Review results and document any decisions before excluding or changing records.

## Scripts
- `01_data_inspection.sql`: inspect records, row count, and schema.
- `02_missing_values.sql`: count missing and blank values.
- `03_duplicate_records.sql`: identify exact duplicates.
- `04_negative_quantities_and_cancellations.sql`: investigate returns and cancellations.
- `05_price_and_date_checks.sql`: investigate prices and date conversion.
- `06_create_cleaned_table.sql`: create a separate cleaned table.
- `07_validate_cleaned_table.sql`: validate the output.

## Cleaning principles
The cleaning script standardizes text and types, and removes exact duplicate rows after standardization. It does not automatically delete returns, cancelled transactions, unusual prices, missing customer IDs, or missing descriptions. These may have business meaning and should be investigated.

Customer ID is retained as a STRING because it is an identifier. InvoiceDate is converted to DATETIME to preserve time information. Price is converted to NUMERIC.

## Status
In progress. Add verified BigQuery results and final cleaning decisions as the project develops.
