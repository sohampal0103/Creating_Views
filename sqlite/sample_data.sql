-- Sample data for SQLite Task 7
BEGIN TRANSACTION;

INSERT INTO customers (id, name, email, country) VALUES
  (1, 'Alice Johnson', 'alice@example.com', 'USA'),
  (2, 'Bob Smith', 'bob@example.com', 'Canada'),
  (3, 'Carlos Diaz', 'carlos@example.com', 'Mexico')
ON CONFLICT(id) DO NOTHING;

INSERT INTO products (id, name, category) VALUES
  (1, 'Wireless Mouse', 'Accessories'),
  (2, 'Mechanical Keyboard', 'Accessories'),
  (3, '27" Monitor', 'Displays'),
  (4, 'USB-C Cable', 'Cables')
ON CONFLICT(id) DO NOTHING;

INSERT INTO orders (id, customer_id, order_date, status) VALUES
  (100, 1, date('now','-10 day'), 'shipped'),
  (101, 1, date('now','-3 day'), 'pending'),
  (102, 2, date('now','-40 day'), 'shipped'),
  (103, 3, date('now','-5 day'), 'pending')
ON CONFLICT(id) DO NOTHING;

INSERT INTO order_items (id, order_id, product_id, quantity, unit_price) VALUES
  (1000, 100, 1, 2, 25.00),
  (1001, 100, 2, 1, 80.00),
  (1002, 101, 3, 1, 300.00),
  (1003, 102, 3, 2, 290.00),
  (1004, 103, 4, 5, 9.99)
ON CONFLICT(id) DO NOTHING;

COMMIT;
