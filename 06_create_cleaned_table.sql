-- Creates a separate cleaned table; raw table is not modified.
-- Review scripts 01-05 first. This removes exact duplicates after standardization.
-- It deliberately retains returns, cancelled transactions, unusual prices,
-- and missing customer IDs/descriptions for transparent business analysis.

CREATE OR REPLACE TABLE `gen-lang-client-0792826497.online_retail.retail_cleaned` AS
WITH standardized AS (
  SELECT
    NULLIF(TRIM(CAST(Invoice AS STRING)), '') AS Invoice,
    NULLIF(TRIM(CAST(StockCode AS STRING)), '') AS StockCode,
    NULLIF(TRIM(CAST(Description AS STRING)), '') AS Description,
    SAFE_CAST(CAST(Quantity AS STRING) AS INT64) AS Quantity,
    SAFE_CAST(CAST(InvoiceDate AS STRING) AS DATETIME) AS InvoiceDate,
    SAFE_CAST(CAST(Price AS STRING) AS NUMERIC) AS Price,
    CASE
      WHEN `Customer ID` IS NULL THEN NULL
      WHEN SAFE_CAST(CAST(`Customer ID` AS STRING) AS INT64) IS NOT NULL
        THEN CAST(SAFE_CAST(CAST(`Customer ID` AS STRING) AS INT64) AS STRING)
      WHEN SAFE_CAST(CAST(`Customer ID` AS STRING) AS FLOAT64) IS NOT NULL
        THEN CAST(SAFE_CAST(CAST(`Customer ID` AS STRING) AS FLOAT64) AS STRING)
      ELSE NULLIF(TRIM(CAST(`Customer ID` AS STRING)), '')
    END AS Customer_ID,
    NULLIF(TRIM(CAST(Country AS STRING)), '') AS Country
  FROM `gen-lang-client-0792826497.online_retail.retail_raw`
),
deduplicated AS (
  SELECT DISTINCT * FROM standardized
)
SELECT
  Invoice, StockCode, Description, Quantity, InvoiceDate, Price,
  Customer_ID, Country,
  CASE
    WHEN STARTS_WITH(UPPER(TRIM(Invoice)), 'C') THEN 'Cancelled'
    WHEN Quantity < 0 THEN 'Return_or_credit'
    ELSE 'Regular_or_other'
  END AS transaction_status,
  IF(Description IS NULL, 'Missing description', 'Description available') AS description_status,
  IF(Customer_ID IS NULL, 'Unknown customer', 'Customer identified') AS customer_status,
  CASE
    WHEN Price IS NULL THEN 'Missing price'
    WHEN Price < 0 THEN 'Negative price'
    WHEN Price = 0 THEN 'Zero price'
    ELSE 'Positive price'
  END AS price_status,
  CASE
    WHEN Quantity IS NULL OR Price IS NULL THEN NULL
    ELSE CAST(Quantity AS NUMERIC) * Price
  END AS line_amount
FROM deduplicated;
