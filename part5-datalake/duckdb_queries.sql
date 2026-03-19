-- ===============================
-- DUCKDB DATA LAKE QUERIES (FINAL)
-- ===============================

-- Q1: List all customers along with total number of orders
SELECT 
    customer.customer_id, 
    COUNT(*) AS total_orders
FROM read_json_auto('datasets/orders.json')
GROUP BY customer.customer_id;

--------------------------------------------------

-- Q2: Find top 3 customers by total order value
SELECT 
    customer.customer_id,
    SUM(item.quantity * item.unit_price) AS total_value
FROM read_json_auto('datasets/orders.json')
CROSS JOIN UNNEST(items) AS t(item)
GROUP BY customer.customer_id
ORDER BY total_value DESC
LIMIT 3;

--------------------------------------------------

-- Q3: List all products purchased by customers from Bangalore
SELECT 
    p.product_name
FROM read_csv_auto('datasets/customers.csv') c
JOIN read_json_auto('datasets/orders.json') o
    ON c.customer_id = o.customer.customer_id
CROSS JOIN UNNEST(o.items) AS t(item)
JOIN read_parquet('datasets/products.parquet') p
    ON item.product_id = p.product_id
WHERE c.city = 'Bangalore';

--------------------------------------------------

-- Q4: Join all three files (customers + orders + products)
SELECT 
    c.name,
    o.order_date,
    p.product_name,
    item.quantity
FROM read_csv_auto('datasets/customers.csv') c
JOIN read_json_auto('datasets/orders.json') o
    ON c.customer_id = o.customer.customer_id
CROSS JOIN UNNEST(o.items) AS t(item)
JOIN read_parquet('datasets/products.parquet') p
    ON item.product_id = p.product_id;