# CASE 11 — Warehouse Management System

**Орындаған:** Копжасар Еділ  
**Тексерген:** Зұпар А.М  
**Тобы:** 26 Lab  
**Пән:** SQL  
**DBMS:** MySQL 8.0+

## Repository structure

```text
Case/
├── README.md
├── sql/
│   ├── 01_schema.sql
│   ├── 02_seed_data.sql
│   ├── 03_analytics_queries.sql
│   └── 04_demo_dml.sql
└── docs/
    ├── START_HERE.txt
    ├── final_report.md
    ├── presentation.md
    └── erd.md
```

## Project overview

A relational database for a distributor's central and regional warehouses. The model covers warehouse locations, categories, suppliers, products, employees, stock balances and movements, purchase orders, goods receipts, inter-warehouse transfers and inventory checks.

## Execution order

Run the scripts in MySQL Workbench or MySQL CLI:

1. `sql/01_schema.sql` — creates the `warehouse_management` database and 15 tables.
2. `sql/02_seed_data.sql` — inserts synthetic demonstration data.
3. `sql/03_analytics_queries.sql` — runs filtering, aggregation, GROUP BY/HAVING, JOIN, CASE and KPI examples.
4. `sql/04_demo_dml.sql` — optional DML demonstration; run separately on a test database. It ends with ROLLBACK.

**Important:** the schema script drops and recreates the project's tables. Do not run it against a production database.

## SQL topics

- Filtering: WHERE, BETWEEN, IN, LIKE, ORDER BY, LIMIT
- Aggregation: COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- INNER, LEFT, RIGHT JOIN and FULL OUTER JOIN equivalent via UNION
- Multi-table JOINs and CASE WHEN
- UPDATE, DELETE, ALTER TABLE and DROP TABLE examples
- Inventory value, low-stock alerts, deadstock and supplier ranking KPIs

## Documentation

- [Full report](docs/final_report.md)
- [10-slide presentation content](docs/presentation.md)
- [ERD relationship diagram](docs/erd.md)
- [Getting started](docs/START_HERE.txt)

This repository contains editable Markdown documentation for the report and presentation and a Mermaid ERD. The complete ZIP package supplied with the project contains the original Word report (`.docx`), PowerPoint presentation (`.pptx`) and graphical ERD image (`.png`).

## Data model

15 core tables: `warehouses`, `warehouse_locations`, `categories`, `suppliers`, `products`, `employees`, `warehouse_stock`, `stock_movements`, `purchase_orders`, `purchase_order_items`, `goods_receipts`, `goods_receipt_items`, `stock_transfers`, `stock_transfer_items`, `inventory_checks`.

Primary and foreign keys define relationships. UNIQUE, NOT NULL, DEFAULT and CHECK constraints help maintain data integrity. All sample records are synthetic and intended for education.
