# Task 7 — Creating Views

Objective: Learn to create and use SQL views for abstraction, reuse, and security.

This folder contains ready-to-run SQL assets for both SQLite (DB Browser for SQLite) and MySQL (MySQL Workbench):

- SQLite: `sqlite/schema.sql`, `sqlite/sample_data.sql`, `sqlite/views.sql`, `sqlite/usage_examples.sql`
- MySQL: `mysql/schema.sql`, `mysql/sample_data.sql`, `mysql/views.sql`, `mysql/usage_examples.sql`

The examples implement a simple sales schema:
- customers, products, orders, order_items
- 5 views demonstrating joins, aggregation, filtering, and denormalization

## Views included
1. v_customer_order_summary — lifetime metrics per customer
2. v_recent_orders — last 30 days of orders
3. v_high_value_orders — orders with total ≥ 1000
4. v_product_sales — units and revenue per product
5. v_order_details — denormalized order line items for reporting

---

## How to run (SQLite)
Use DB Browser for SQLite and run the scripts in order:
1) Open or create a database file (*.sqlite or *.db)
2) Execute in order:
   - `sqlite/schema.sql`
   - `sqlite/sample_data.sql`
   - `sqlite/views.sql`
   - `sqlite/usage_examples.sql`

Notes:
- The scripts are idempotent enough for demo (tables are created if not existing; drop views is not required but views use IF NOT EXISTS).
- Date filter in `v_recent_orders` uses `date('now','-30 day')`.

## How to run (MySQL)
In MySQL Workbench:
1) Select your schema (database) or create one (e.g. `CREATE DATABASE task7; USE task7;`).
2) Execute in order:
   - `mysql/schema.sql`
   - `mysql/sample_data.sql`
   - `mysql/views.sql`
   - `mysql/usage_examples.sql`

Notes:
- The scripts assume you already selected the target schema with `USE your_db;`.
- Date filter in `v_recent_orders` uses `CURDATE() - INTERVAL 30 DAY`.

---

## What to look for
- Abstraction: query complex joins via simple SELECTs from views
- Reuse: same business logic (e.g., order totals) reused consistently
- Security (MySQL): expose limited columns via views and grant only on views

If you have an existing schema, share table/column names and we can tailor the views to your exact structure.
