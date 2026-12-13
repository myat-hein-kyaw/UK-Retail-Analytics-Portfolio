USE retail_analytics;

-- Total records
SELECT COUNT(*) AS total_records
FROM sales_raw;

-- Duplicate records
SELECT sale_id, COUNT(*) AS occurrences
FROM sales_raw
GROUP BY sale_id
HAVING COUNT(*) > 1;

-- Missing customer IDs
SELECT *
FROM sales_raw
WHERE customer_id IS NULL
   OR TRIM(customer_id) = '';
   
-- Invalid product references
SELECT s.sale_id, s.product_id, s.quantity
FROM sales_raw AS s
LEFT JOIN products AS p
    ON s.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Negative quantities
SELECT *
FROM sales_raw
WHERE quantity < 0;

-- Inconsistent channel formatting
SELECT BINARY channel AS channel_format,
       COUNT(*) AS total_records
FROM sales_raw
GROUP BY BINARY channel;