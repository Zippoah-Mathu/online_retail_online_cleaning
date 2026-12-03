-- Count exact duplicate rows.
SELECT
  COUNT(*) AS total_records,
  COUNT(DISTINCT TO_JSON_STRING(t)) AS unique_records,
  COUNT(*) - COUNT(DISTINCT TO_JSON_STRING(t)) AS duplicate_records
FROM `gen-lang-client-0792826497.online_retail.retail_raw` AS t;

-- Preview duplicate groups.
SELECT TO_JSON_STRING(t) AS row_contents, COUNT(*) AS occurrences
FROM `gen-lang-client-0792826497.online_retail.retail_raw` AS t
GROUP BY row_contents
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 20;
