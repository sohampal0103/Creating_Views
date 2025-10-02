-- Sample data for MySQL Task 7
-- Ensure you are using the correct database: USE your_db;
START TRANSACTION;

INSERT INTO customers (id, name, email, country) VALUES
  (1, 'Alice Johnson', 'alice@example.com', 'USA'),
  (2, 'Bob Smith', 'bob@example.com', 'Canada'),
  (3, 'Carlos Diaz', 'carlos@example.com', 'Mexico')
ON DUPLICATE KEY UPDATE name=VALUES(name), email=VALUES(email), country=VALUES(country);

INSERT INTO products (id, name, category) VALUES
  (1, 'Wireless Mouse', 'Accessories'),
  (2, 'Mechanical Keyboard', 'Accessories'),
  (3, '27" Monitor', 'Displays'),
  (4, 'USB-C Cable', 'Cables')
ON DUPLICATE KEY UPDATE name=VALUES(name), category=VALUES(category);

INSERT INTO orders (id, customer_id, order_date, status) VALUES
  (100, 1, (CURDATE() - INTERVAL 10 DAY), 'shipped'),
  (101, 1, (CURDATE() - INTERVAL 3 DAY), 'pending'),
  (102, 2, (CURDATE() - INTERVAL 40 DAY), 'shipped'),
  (103, 3, (CURDATE() - INTERVAL 5 DAY), 'pending')
ON DUPLICATE KEY UPDATE customer_id=VALUES(customer_id), order_date=VALUES(order_date), status=VALUES(status);

INSERT INTO order_items (id, order_id, product_id, quantity, unit_price) VALUES
  (1000, 100, 1, 2, 25.00),
  (1001, 100, 2, 1, 80.00),
  (1002, 101, 3, 1, 300.00),
  (1003, 102, 3, 2, 290.00),
  (1004, 103, 4, 5, 9.99)
ON DUPLICATE KEY UPDATE order_id=VALUES(order_id), product_id=VALUES(product_id), quantity=VALUES(quantity), unit_price=VALUES(unit_price);

COMMIT;
