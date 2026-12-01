-- Inspect raw table. Replace YOUR_PROJECT_ID.
SELECT * FROM `YOUR_PROJECT_ID.online_retail.retail_raw` LIMIT 10;

SELECT COUNT(*) AS total_records
FROM `YOUR_PROJECT_ID.online_retail.retail_raw`;

SELECT column_name, data_type
FROM `YOUR_PROJECT_ID.online_retail.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name = 'retail_raw'
ORDER BY ordinal_position;
