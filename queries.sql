-- ==========================================
-- Useful Queries for E-commerce DB
-- ==========================================
USE ecommerce;

-- a) Customers who placed an order in last 30 days
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- b) Total order amount by each customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.name;

-- c) Update price of Product C
UPDATE products
SET price = 45.00
WHERE name = 'Product C';

-- d) Add discount column to products
ALTER TABLE products
ADD COLUMN discount DECIMAL(5,2) DEFAULT 0.00;

-- e) Top 3 highest priced products
SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 3;

-- f) Customers who ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

-- g) Orders with customer name and date
SELECT c.name, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- h) Orders with amount > 150.00
SELECT *
FROM orders
WHERE total_amount > 150.00;

-- i) Average order value
SELECT AVG(total_amount) AS average_order_value
FROM orders;
