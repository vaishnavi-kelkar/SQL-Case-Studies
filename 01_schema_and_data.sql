-- =========================================
-- SQL Case Study: E-Commerce Sales Database
-- Author: Vaishnavi Kelkar
-- =========================================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Sample Data

INSERT INTO customers VALUES
(1, 'Asha Rao', 'Bangalore', '2025-01-10'),
(2, 'Vikram Shetty', 'Udupi', '2025-02-15'),
(3, 'Priya Nair', 'Mangalore', '2025-03-01'),
(4, 'Rohan Mehta', 'Mumbai', '2025-03-20'),
(5, 'Sneha Pai', 'Udupi', '2025-04-05');

INSERT INTO products VALUES
(101, 'Wireless Mouse', 'Electronics', 499.00),
(102, 'Office Chair', 'Furniture', 3500.00),
(103, 'Notebook Set', 'Stationery', 150.00),
(104, 'Bluetooth Speaker', 'Electronics', 1200.00),
(105, 'Desk Lamp', 'Furniture', 800.00);

INSERT INTO orders VALUES
(1001, 1, '2025-05-01'),
(1002, 2, '2025-05-03'),
(1003, 1, '2025-05-10'),
(1004, 3, '2025-05-12'),
(1005, 4, '2025-05-15'),
(1006, 2, '2025-05-20'),
(1007, 5, '2025-05-22');

INSERT INTO order_items VALUES
(1, 1001, 101, 2),
(2, 1001, 103, 5),
(3, 1002, 102, 1),
(4, 1003, 104, 1),
(5, 1004, 105, 2),
(6, 1005, 101, 1),
(7, 1005, 104, 1),
(8, 1006, 103, 10),
(9, 1007, 102, 1);
