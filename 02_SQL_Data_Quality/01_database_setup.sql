Create Database IF NOT EXISTS retail_analytics;

USE retail_analytics;

SELECT DATABASE();

USE retail_analytics;

CREATE TABLE IF NOT EXISTS products (
	product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price_gbp DECIMAL(10,2),
    unit_cost_gbp DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS customers (
	customer_id VARCHAR(10) PRIMARY KEY,
    region VARCHAR(50),
    segment VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS inventory (
	product_id VARCHAR(10) PRIMARY KEY,
    stock_on_hand INT,
    reorder_level INT
);

CREATE TABLE IF NOT EXISTS sales_raw (
	row_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_id VARCHAR(10),
    sale_date DATE,
    product_id VARCHAR(10),
    customer_id VARCHAR(10),
    quantity INT,
    channel VARCHAR(30)
);

SHOW TABLES;