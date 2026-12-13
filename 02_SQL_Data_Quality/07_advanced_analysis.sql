USE retail_analytics;

WITH product_performance AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(s.quantity * p.unit_price_gbp) AS revenue,
        SUM(s.quantity * 
            (p.unit_price_gbp - p.unit_cost_gbp)) AS gross_profit
    FROM sales_clean AS s
    INNER JOIN products AS p
        ON s.product_id = p.product_id
    GROUP BY p.product_id, p.product_name, p.category
)

SELECT *,
    DENSE_RANK() OVER (
        ORDER BY revenue DESC
    ) AS revenue_rank,
    DENSE_RANK() OVER (
        PARTITION BY category
        ORDER BY gross_profit DESC
    ) AS category_profit_rank
FROM product_performance
ORDER BY revenue_rank, product_id;