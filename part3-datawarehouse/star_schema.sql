-- ===============================
-- STAR SCHEMA DESIGN
-- ===============================

-- Dimension: Date
CREATE TABLE dim_date (
    date_id DATE PRIMARY KEY,
    year INT,
    month INT,
    day INT
);

-- Dimension: Product
CREATE TABLE dim_product (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

-- Dimension: Store
CREATE TABLE dim_store (
    store_id VARCHAR(10) PRIMARY KEY,
    store_name VARCHAR(100),
    city VARCHAR(50)
);

-- Fact Table
CREATE TABLE fact_sales (
    sale_id INT PRIMARY KEY,
    date_id DATE,
    product_id VARCHAR(10),
    store_id VARCHAR(10),
    quantity INT,
    total_amount INT,
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id)
);

-- ===============================
-- SAMPLE DATA INSERTION
-- ===============================

-- Date
INSERT INTO dim_date VALUES
('2023-01-01', 2023, 1, 1),
('2023-02-01', 2023, 2, 1),
('2023-03-01', 2023, 3, 1),
('2023-04-01', 2023, 4, 1),
('2023-05-01', 2023, 5, 1);

-- Product
INSERT INTO dim_product VALUES
('P001', 'Laptop', 'Electronics'),
('P002', 'Mobile', 'Electronics'),
('P003', 'Tablet', 'Electronics'),
('P004', 'Notebook', 'Stationery'),
('P005', 'Pen', 'Stationery');

-- Store
INSERT INTO dim_store VALUES
('S001', 'Store A', 'Mumbai'),
('S002', 'Store B', 'Delhi'),
('S003', 'Store C', 'Bangalore'),
('S004', 'Store D', 'Chennai'),
('S005', 'Store E', 'Pune');

-- Fact Sales
INSERT INTO fact_sales VALUES
(1, '2023-01-01', 'P001', 'S001', 1, 55000),
(2, '2023-02-01', 'P002', 'S002', 2, 60000),
(3, '2023-03-01', 'P003', 'S003', 1, 20000),
(4, '2023-04-01', 'P004', 'S004', 5, 600),
(5, '2023-05-01', 'P005', 'S005', 10, 2500),
(6, '2023-01-01', 'P002', 'S001', 1, 30000),
(7, '2023-02-01', 'P003', 'S002', 2, 40000),
(8, '2023-03-01', 'P001', 'S003', 1, 55000),
(9, '2023-04-01', 'P005', 'S004', 8, 2000),
(10, '2023-05-01', 'P004', 'S005', 6, 720);