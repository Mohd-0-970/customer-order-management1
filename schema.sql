CREATE DATABASE order_management;
USE order_management;

CREATE TABLE customers(
	customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    signup_date date
);

-- Products Table
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);   

CREATE TABLE orders(
	order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert Customers
INSERT INTO customers (name, email, city, signup_date) VALUES
('Rahul Sharma',   'rahul@email.com',   'Mumbai',    '2023-01-15'),
('Priya Singh',    'priya@email.com',   'Delhi',     '2023-02-20'),
('Amit Patel',     'amit@email.com',    'Bangalore', '2023-03-10'),
('Sneha Reddy',    'sneha@email.com',   'Hyderabad', '2023-04-05'),
('Vikram Nair',    'vikram@email.com',  'Chennai',   '2023-05-12'),
('Anjali Gupta',   'anjali@email.com',  'Pune',      '2023-06-18'),
('Rohan Mehta',    'rohan@email.com',   'Kolkata',   '2023-07-22'),
('Deepa Joshi',    'deepa@email.com',   'Bangalore', '2023-08-30'),
('Karan Verma',    'karan@email.com',   'Mumbai',    '2023-09-14'),
('Meera Iyer',     'meera@email.com',   'Chennai',   '2023-10-01');

-- Insert Products
INSERT INTO products (product_name, category, price) VALUES
('Laptop Pro',      'Electronics',  75000.00),
('Wireless Mouse',  'Electronics',   1500.00),
('Office Chair',    'Furniture',    12000.00),
('Standing Desk',   'Furniture',    25000.00),
('Notebook Pack',   'Stationery',     500.00),
('Pen Set',         'Stationery',     250.00),
('Monitor 24"',     'Electronics',  18000.00),
('Keyboard',        'Electronics',   3500.00),
('Desk Lamp',       'Furniture',     2000.00),
('Headphones',      'Electronics',   8000.00);

-- Insert Orders
INSERT INTO orders (customer_id, product_id, quantity, order_date, status) VALUES
(1, 1, 1, '2023-11-01', 'Delivered'),
(2, 3, 2, '2023-11-05', 'Delivered'),
(3, 7, 1, '2023-11-10', 'Delivered'),
(1, 2, 3, '2023-11-15', 'Delivered'),
(4, 10, 1, '2023-12-01', 'Delivered'),
(5, 4, 1, '2023-12-05', 'Delivered'),
(6, 8, 2, '2023-12-10', 'Delivered'),
(3, 1, 1, '2023-12-15', 'Delivered'),
(7, 5, 5, '2024-01-03', 'Delivered'),
(8, 9, 2, '2024-01-10', 'Delivered'),
(2, 10, 1, '2024-01-15', 'Delivered'),
(9, 2, 4, '2024-01-20', 'Delivered'),
(10, 6, 3, '2024-02-01', 'Delivered'),
(1, 7, 1, '2024-02-10', 'Delivered'),
(5, 8, 1, '2024-02-15', 'Delivered');

-- total revenue

SELECT
	ROUND(SUM(P.price*O.quantity),2) AS total_revenue
FROM orders O JOIN products P on O.product_id=P.product_id; 

-- 2. Top 5 Customers by Revenue
SELECT 
    c.name,
    c.city,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(p.price * o.quantity), 2) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_id, c.name, c.city
ORDER BY total_spent DESC
LIMIT 5;

-- 3. Revenue by Product Category
SELECT 
    p.category,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(p.price * o.quantity), 2) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- 4. Monthly Sales Trend
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    COUNT(order_id) AS orders_placed,
    ROUND(SUM(p.price * o.quantity), 2) AS monthly_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY month
ORDER BY month;

-- 5. Best Selling Products
SELECT 
    p.product_name,
    p.category,
    SUM(o.quantity) AS units_sold,
    ROUND(SUM(p.price * o.quantity), 2) AS revenue_generated
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY units_sold DESC;





 
    
    
    
    