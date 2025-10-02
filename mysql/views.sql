-- MySQL views for Task 7
-- Ensure you are using the correct database: USE your_db;

-- 1) Customer order summary
CREATE OR REPLACE VIEW v_customer_order_summary AS
SELECT
  c.id AS customer_id,
  c.name AS customer_name,
  COUNT(DISTINCT o.id) AS orders_count,
  IFNULL(SUM(oi.quantity * oi.unit_price), 0) AS lifetime_value,
  MAX(o.order_date) AS last_order_date
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
LEFT JOIN order_items oi ON oi.order_id = o.id
GROUP BY c.id, c.name;

-- 2) Recent orders (last 30 days)
CREATE OR REPLACE VIEW v_recent_orders AS
SELECT o.*
FROM orders o
WHERE o.order_date >= (CURDATE() - INTERVAL 30 DAY);

-- 3) High-value orders (order total ≥ 1000)
CREATE OR REPLACE VIEW v_high_value_orders AS
SELECT
  o.id AS order_id,
  o.customer_id,
  o.order_date,
  SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
GROUP BY o.id, o.customer_id, o.order_date
HAVING order_total >= 1000;

-- 4) Product sales (units and revenue)
CREATE OR REPLACE VIEW v_product_sales AS
SELECT
  p.id AS product_id,
  p.name AS product_name,
  p.category,
  IFNULL(SUM(oi.quantity), 0) AS units_sold,
  IFNULL(SUM(oi.quantity * oi.unit_price), 0) AS revenue
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.id
GROUP BY p.id, p.name, p.category;

-- 5) Order details (denormalized)
CREATE OR REPLACE VIEW v_order_details AS
SELECT
  o.id AS order_id,
  o.order_date,
  o.status,
  c.id AS customer_id,
  c.name AS customer_name,
  p.id AS product_id,
  p.name AS product_name,
  oi.quantity,
  oi.unit_price,
  (oi.quantity * oi.unit_price) AS line_total
FROM orders o
JOIN customers c ON c.id = o.customer_id
JOIN order_items oi ON oi.order_id = o.id
JOIN products p ON p.id = oi.product_id;

-- Security/abstraction example (limited columns)
CREATE OR REPLACE VIEW v_customer_public AS
SELECT id, name, country FROM customers;
