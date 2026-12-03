-- Investigate returns and cancellation indicators.
SELECT
  COUNT(*) AS total_records,
  COUNTIF(Quantity < 0) AS negative_quantity_records,
  COUNTIF(Quantity = 0) AS zero_quantity_records,
  COUNTIF(Quantity > 0) AS positive_quantity_records,
  COUNTIF(STARTS_WITH(UPPER(TRIM(CAST(Invoice AS STRING))), 'C')) AS cancelled_invoice_records,
  COUNTIF(Quantity < 0 AND STARTS_WITH(UPPER(TRIM(CAST(Invoice AS STRING))), 'C')) AS both_conditions,
  COUNTIF(Quantity >= 0 AND STARTS_WITH(UPPER(TRIM(CAST(Invoice AS STRING))), 'C')) AS cancelled_with_nonnegative_quantity,
  COUNTIF(Quantity < 0 AND NOT STARTS_WITH(UPPER(TRIM(CAST(Invoice AS STRING))), 'C')) AS negative_without_cancel_prefix
FROM gen-lang-client-0792826497.online_retail.retail_raw`;

SELECT *
FROM `gen-lang-client-0792826497.online_retail.retail_raw`
WHERE Quantity < 0
  AND NOT STARTS_WITH(UPPER(TRIM(CAST(Invoice AS STRING))), 'C')
LIMIT 50;

SELECT *
FROM `gen-lang-client-0792826497.online_retail.retail_raw`
WHERE STARTS_WITH(UPPER(TRIM(CAST(Invoice AS STRING))), 'C')
  AND Quantity >= 0
LIMIT 50;
