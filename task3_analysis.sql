
-- TASK 3: SQL FOR DATA ANALYSIS

-- 1. Create Tables
CREATE TABLE Customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    city TEXT
);

CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date TEXT,
    amount REAL
);

CREATE TABLE Products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    price REAL
);

-- 2. Insert Customers
INSERT INTO Customers VALUES
(1, 'Rahul', 'Mumbai'),
(2, 'Priya', 'Pune'),
(3, 'Amit', 'Nashik'),
(4, 'Sneha', 'Thane'),
(5, 'Neha', 'Mumbai');

-- 3. Insert Orders
INSERT INTO Orders VALUES
(101, 1, '2026-01-10', 2500),
(102, 2, '2026-01-11', 3500),
(103, 1, '2026-01-12', 1500),
(104, 3, '2026-01-13', 4000),
(105, 4, '2026-01-14', 2000),
(106, 5, '2026-01-15', 5000);

-- 4. Insert Products
INSERT INTO Products VALUES
(301, 'Laptop', 45000),
(302, 'Mobile', 20000),
(303, 'Headphones', 1500),
(304, 'Keyboard', 1200),
(305, 'Mouse', 500);

-- 5. SELECT
SELECT * FROM Customers;

-- 6. WHERE
SELECT * FROM Customers
WHERE city = 'Mumbai';

-- 7. ORDER BY
SELECT * FROM Orders
ORDER BY amount DESC;

-- 8. GROUP BY
SELECT city, COUNT(*) AS total_customers
FROM Customers
GROUP BY city;

-- 9. Aggregate Functions
SELECT SUM(amount) AS total_revenue,
AVG(amount) AS average_order
FROM Orders;

-- 10. INNER JOIN
SELECT Customers.customer_name,
Orders.order_id, Orders.amount
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- 11. LEFT JOIN
SELECT Customers.customer_name,
Orders.order_id, Orders.amount
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- 12. SUBQUERY
SELECT customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
    WHERE amount > 3000
);

-- 13. VIEW
CREATE VIEW Customer_Sales AS
SELECT Customers.customer_name,
Orders.order_id, Orders.amount
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- 14. INDEX
CREATE INDEX idx_orders_customer
ON Orders(customer_id);
