-- Validate the cleaned output.
SELECT COUNT(*) AS cleaned_record_count
FROM `gen-lang-client-0792826497.online_retail.retail_cleaned`;

SELECT
  COUNT(*) AS total_records,
  COUNTIF(Invoice IS NULL) AS missing_invoice,
  COUNTIF(StockCode IS NULL) AS missing_stockcode,
  COUNTIF(Description IS NULL) AS missing_description,
  COUNTIF(Quantity IS NULL) AS missing_quantity,
  COUNTIF(InvoiceDate IS NULL) AS missing_invoice_date,
  COUNTIF(Price IS NULL) AS missing_price,
  COUNTIF(Customer_ID IS NULL) AS missing_customer_id,
  COUNTIF(Country IS NULL) AS missing_country
FROM `gen-lang-client-0792826497.online_retail.retail_cleaned`;

SELECT
  COUNT(*) - COUNT(DISTINCT TO_JSON_STRING(t)) AS remaining_exact_duplicates
FROM `gen-lang-client-0792826497.online_retail.retail_cleaned` AS t;

SELECT transaction_status, COUNT(*) AS records
FROM `gen-lang-client-0792826497.online_retail.retail_cleaned`
GROUP BY transaction_status
ORDER BY records DESC;

SELECT price_status, COUNT(*) AS records
FROM `gen-lang-client-0792826497.online_retail.retail_cleaned`
GROUP BY price_status
ORDER BY records DESC;
