-- ===============================
-- TABLE CREATION (3NF DESIGN)
-- ===============================

-- Customers Table
CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50) NOT NULL
);

-- Products Table
CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price INT NOT NULL
);

-- Sales Representatives Table
CREATE TABLE sales_reps (
    sales_rep_id VARCHAR(10) PRIMARY KEY,
    sales_rep_name VARCHAR(100) NOT NULL,
    sales_rep_email VARCHAR(100) NOT NULL,
    office_address TEXT NOT NULL
);

-- Orders Table
CREATE TABLE orders (
    order_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10) NOT NULL,
    sales_rep_id VARCHAR(10) NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (sales_rep_id) REFERENCES sales_reps(sales_rep_id)
);

-- Order Items Table
CREATE TABLE order_items (
    order_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ===============================
-- INSERT DATA (MIN 5 ROWS EACH)
-- ===============================

-- Customers
INSERT INTO customers VALUES
('C001', 'Rohan Mehta', 'rohan@gmail.com', 'Mumbai'),
('C002', 'Priya Sharma', 'priya@gmail.com', 'Delhi'),
('C003', 'Amit Verma', 'amit@gmail.com', 'Bangalore'),
('C004', 'Sneha Kapoor', 'sneha@gmail.com', 'Mumbai'),
('C005', 'Rahul Singh', 'rahul@gmail.com', 'Delhi');

-- Products
INSERT INTO products VALUES
('P001', 'Laptop', 'Electronics', 55000),
('P002', 'Smartphone', 'Electronics', 30000),
('P003', 'Tablet', 'Electronics', 20000),
('P004', 'Notebook', 'Stationery', 120),
('P007', 'Pen Set', 'Stationery', 250);

-- Sales Representatives
INSERT INTO sales_reps VALUES
('SR01', 'Deepak Joshi', 'deepak@corp.com', 'Mumbai HQ, Nariman Point'),
('SR02', 'Anita Desai', 'anita@corp.com', 'Delhi Office, Connaught Place'),
('SR03', 'Ravi Kumar', 'ravi@corp.com', 'Bangalore Office'),
('SR04', 'Neha Singh', 'neha@corp.com', 'Mumbai HQ'),
('SR05', 'Amit Shah', 'amit@corp.com', 'Delhi Office');

-- Orders
INSERT INTO orders VALUES
('ORD1001', 'C001', 'SR01', '2023-01-10'),
('ORD1002', 'C002', 'SR02', '2023-01-17'),
('ORD1003', 'C003', 'SR03', '2023-02-05'),
('ORD1004', 'C004', 'SR01', '2023-03-12'),
('ORD1005', 'C005', 'SR02', '2023-04-20');

-- Order Items
INSERT INTO order_items VALUES
('ORD1001', 'P001', 1),
('ORD1002', 'P004', 4),
('ORD1003', 'P002', 2),
('ORD1004', 'P007', 3),
('ORD1005', 'P003', 1);