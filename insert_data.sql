-- ==========================================
-- Insert Sample Data
-- ==========================================
USE ecommerce;

-- Customers
INSERT INTO customers (name, email, address) VALUES
('Alice Johnson', 'alice@example.com', '123 Main St'),
('Bob Smith', 'bob@example.com', '456 Park Ave'),
('Charlie Brown', 'charlie@example.com', '789 Market Rd');

-- Products
INSERT INTO products (name, price, description) VALUES
('Product A', 50.00, 'High quality product A'),
('Product B', 30.00, 'Affordable product B'),
('Product C', 40.00, 'Popular product C'),
('Product D', 100.00, 'Premium product D');

-- Orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 5 DAY, 120.00),
(2, CURDATE() - INTERVAL 15 DAY, 250.00),
(3, CURDATE() - INTERVAL 40 DAY, 80.00);

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),   -- Order 1 has 2 units of Product A
(1, 2, 1),   -- Order 1 has 1 unit of Product B
(2, 3, 3),   -- Order 2 has 3 units of Product C
(3, 1, 1);   -- Order 3 has 1 unit of Product A
