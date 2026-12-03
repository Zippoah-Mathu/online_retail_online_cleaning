-- Investigate price values.
SELECT
  COUNTIF(Price = 0) AS zero_price_records,
  COUNTIF(Price < 0) AS negative_price_records,
  COUNTIF(Price > 0) AS positive_price_records
FROM `gen-lang-client-0792826497.online_retail.retail_raw`;

SELECT *
FROM `gen-lang-client-0792826497.online_retail.retail_raw`
WHERE Price <= 0
LIMIT 50;

-- Test InvoiceDate conversion to DATETIME.
SELECT
  COUNT(*) AS total_records,
  COUNTIF(InvoiceDate IS NOT NULL
    AND SAFE_CAST(CAST(InvoiceDate AS STRING) AS DATETIME) IS NULL) AS invalid_datetime_records
FROM `gen-lang-client-0792826497.online_retail.retail_raw`;

SELECT
  InvoiceDate AS original_invoice_date,
  SAFE_CAST(CAST(InvoiceDate AS STRING) AS DATETIME) AS converted_invoice_datetime
FROM `YOUR_PROJECT_ID.online_retail.retail_raw`
LIMIT 20;
