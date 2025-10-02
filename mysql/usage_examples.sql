-- MySQL usage examples for Task 7
-- Ensure you are using the correct database: USE your_db;

-- Top customers by LTV
SELECT * FROM v_customer_order_summary ORDER BY lifetime_value DESC LIMIT 10;

-- Recent orders
SELECT id, customer_id, order_date FROM v_recent_orders ORDER BY order_date DESC;

-- High value orders joined with customer name
SELECT hv.order_id, c.name AS customer_name, hv.order_total
FROM v_high_value_orders hv
JOIN customers c ON c.id = hv.customer_id
ORDER BY hv.order_total DESC;

-- Product sales report
SELECT * FROM v_product_sales WHERE category = 'Accessories' ORDER BY revenue DESC LIMIT 5;

-- Revenue by day
SELECT order_date, SUM(line_total) AS revenue
FROM v_order_details
GROUP BY order_date
ORDER BY order_date DESC;

-- Customer last N purchases (example for customer 1)
SELECT *
FROM v_order_details
WHERE customer_id = 1
ORDER BY order_date DESC
LIMIT 10;
