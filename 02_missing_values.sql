-- Count NULL and blank values.
SELECT
  COUNT(*) AS total_records,
  COUNTIF(Invoice IS NULL OR TRIM(CAST(Invoice AS STRING)) = '') AS missing_invoice,
  COUNTIF(StockCode IS NULL OR TRIM(CAST(StockCode AS STRING)) = '') AS missing_stockcode,
  COUNTIF(Description IS NULL OR TRIM(CAST(Description AS STRING)) = '') AS missing_description,
  COUNTIF(Quantity IS NULL) AS missing_quantity,
  COUNTIF(InvoiceDate IS NULL OR TRIM(CAST(InvoiceDate AS STRING)) = '') AS missing_invoice_date,
  COUNTIF(Price IS NULL) AS missing_price,
  COUNTIF(`Customer ID` IS NULL OR TRIM(CAST(`Customer ID` AS STRING)) = '') AS missing_customer_id,
  COUNTIF(Country IS NULL OR TRIM(CAST(Country AS STRING)) = '') AS missing_country
FROM `YOUR_PROJECT_ID.online_retail.retail_raw`;

-- Inspect imported Customer ID values.
SELECT CAST(`Customer ID` AS STRING) AS customer_id_as_imported, COUNT(*) AS row_count
FROM `YOUR_PROJECT_ID.online_retail.retail_raw`
GROUP BY customer_id_as_imported
ORDER BY row_count DESC
LIMIT 20;
