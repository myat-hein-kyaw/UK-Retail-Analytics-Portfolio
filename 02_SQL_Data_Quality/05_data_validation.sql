USE retail_analytics;

SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(DISTINCT sale_id) AS duplicate_records,
    SUM(customer_id IS NULL OR TRIM(customer_id) = '') AS missing_ids,
    SUM(customer_id = 'UNKNOWN') AS unknown_customers,
    SUM(quantity < 0) AS negative_quantities
FROM sales_clean;

-- Validate standardised channels
SELECT channel, COUNT(*) AS transactions
FROM sales_clean
GROUP BY channel;

-- Validate unmatched product references
SELECT s.sale_id, s.product_id
FROM sales_clean AS s
LEFT JOIN products AS p
    ON s.product_id = p.product_id
WHERE p.product_id IS NULL;