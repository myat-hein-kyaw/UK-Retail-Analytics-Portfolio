USE retail_analytics;

SELECT
    COUNT(*) AS total_transactions,
    SUM(s.quantity) AS net_units,
    COUNT(p.product_id) AS reportable_transactions,
    SUM(s.quantity * p.unit_price_gbp) AS total_revenue,
    SUM(s.quantity * p.unit_cost_gbp) AS total_cost,
    SUM(s.quantity * (p.unit_price_gbp - p.unit_cost_gbp))
        AS gross_profit,
    ROUND(
        100 * SUM(s.quantity * (p.unit_price_gbp - p.unit_cost_gbp))
        / NULLIF(SUM(s.quantity * p.unit_price_gbp), 0), 2
    ) AS profit_margin_pct,
    ROUND(100.0 * COUNT(p.product_id) / COUNT(*), 2)
        AS reporting_coverage_pct
FROM sales_clean AS s
LEFT JOIN products AS p
    ON s.product_id = p.product_id;
    
-- Category performance
SELECT
    p.category,
    SUM(s.quantity * p.unit_price_gbp) AS revenue,
    SUM(s.quantity * (p.unit_price_gbp - p.unit_cost_gbp))
        AS gross_profit
FROM sales_clean AS s
INNER JOIN products AS p
    ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Channel performance
SELECT
    s.channel,
    COUNT(*) AS transactions,
    SUM(s.quantity * p.unit_price_gbp) AS revenue,
    SUM(s.quantity * (p.unit_price_gbp - p.unit_cost_gbp))
        AS gross_profit
FROM sales_clean AS s
LEFT JOIN products AS p
    ON s.product_id = p.product_id
GROUP BY s.channel;

-- Inventory reorder analysis
SELECT
    p.product_name,
    i.stock_on_hand,
    i.reorder_level,
    GREATEST(i.reorder_level - i.stock_on_hand, 0)
        AS stock_shortfall
FROM inventory AS i
INNER JOIN products AS p
    ON i.product_id = p.product_id
WHERE i.stock_on_hand <= i.reorder_level
ORDER BY stock_shortfall DESC;