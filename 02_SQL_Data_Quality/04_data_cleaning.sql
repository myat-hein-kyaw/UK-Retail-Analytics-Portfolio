USE retail_analytics;

CREATE TABLE sales_clean AS
SELECT
    sale_id,
    sale_date,
    product_id,
    COALESCE(NULLIF(TRIM(customer_id), ''),
             'UNKNOWN') AS customer_id,
    quantity,
    CASE
        WHEN LOWER(TRIM(channel)) = 'online' THEN 'Online'
        WHEN LOWER(TRIM(channel)) = 'store' THEN 'Store'
        ELSE 'Unknown'
    END AS channel
FROM (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY sale_id
            ORDER BY row_id
        ) AS rn
    FROM sales_raw
) AS ranked
WHERE rn = 1;

SELECT COUNT(*) AS cleaned_records
FROM sales_clean;