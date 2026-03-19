-- ===============================
-- DATA WAREHOUSE ANALYTICAL QUERIES
-- ===============================

-- Q1: Total sales amount by product category
SELECT 
    dp.category,
    SUM(fs.total_amount) AS total_sales
FROM fact_sales fs
JOIN dim_product dp ON fs.product_id = dp.product_id
GROUP BY dp.category;

--------------------------------------------------

-- Q2: Total sales by city (store location)
SELECT 
    ds.city,
    SUM(fs.total_amount) AS total_sales
FROM fact_sales fs
JOIN dim_store ds ON fs.store_id = ds.store_id
GROUP BY ds.city;

--------------------------------------------------

-- Q3: Monthly sales trend (year and month)
SELECT 
    dd.year,
    dd.month,
    SUM(fs.total_amount) AS monthly_sales
FROM fact_sales fs
JOIN dim_date dd ON fs.date_id = dd.date_id
GROUP BY dd.year, dd.month
ORDER BY dd.year, dd.month;

--------------------------------------------------

-- Q4: Top 3 products by total sales amount
SELECT 
    dp.product_name,
    SUM(fs.total_amount) AS total_sales
FROM fact_sales fs
JOIN dim_product dp ON fs.product_id = dp.product_id
GROUP BY dp.product_name
ORDER BY total_sales DESC
LIMIT 3;

--------------------------------------------------

-- Q5: Total quantity sold per product
SELECT 
    dp.product_name,
    SUM(fs.quantity) AS total_quantity
FROM fact_sales fs
JOIN dim_product dp ON fs.product_id = dp.product_id
GROUP BY dp.product_name
ORDER BY total_quantity DESC;