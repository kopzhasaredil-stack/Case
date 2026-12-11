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
    ├── final_report.docx
    ├── presentation.pptx
    └── erd.webp
```

## Project overview

A relational database for a distributor's central and regional warehouses. The system models warehouses and storage locations, product categories, suppliers, employees, inventory balances, stock movements, purchase orders, goods receipts, inter-warehouse transfers and inventory checks.

## Database model

The schema contains 15 core tables: `warehouses`, `warehouse_locations`, `categories`, `suppliers`, `products`, `employees`, `warehouse_stock`, `stock_movements`, `purchase_orders`, `purchase_order_items`, `goods_receipts`, `goods_receipt_items`, `stock_transfers`, `stock_transfer_items`, `inventory_checks`.

Primary and foreign keys enforce relationships. UNIQUE, NOT NULL, DEFAULT and CHECK constraints protect data quality. The ERD diagram is stored in `docs/erd.webp`.

## Run the project

Open MySQL Workbench or MySQL CLI and execute in this order:

1. `sql/01_schema.sql` — creates database `warehouse_management` and all tables.
2. `sql/02_seed_data.sql` — inserts sample entities and demonstration data.
3. `sql/03_analytics_queries.sql` — run the required analytical queries and KPI reports.

Run `sql/04_demo_dml.sql` separately to demonstrate UPDATE, DELETE, ALTER and DROP in a transaction. It ends with ROLLBACK for the two persistent UPDATE statements. Use a test database only.

## Included SQL topics

- Filtering: WHERE, BETWEEN, IN, LIKE, ORDER BY, LIMIT
- Aggregations: COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- INNER, LEFT and RIGHT JOIN; FULL OUTER JOIN equivalent using UNION
- Multi-table JOINs
- CASE WHEN
- UPDATE, DELETE, ALTER TABLE, DROP TABLE
- Inventory value, low-stock alerts, deadstock and supplier ranking KPIs

## Business workflows

- Purchase products from suppliers and receive deliveries.
- Record received goods in warehouse storage locations.
- Track on-hand and reserved stock.
- Transfer products between warehouses.
- Compare counted quantities with system balances.
- Flag items below their reorder levels.

## Project documentation

- `docs/final_report.docx` — written report.
- `docs/presentation.pptx` — presentation.
- `docs/erd.webp` — entity relationship diagram.

All sample records are synthetic and intended for educational use only. The schema script drops existing project tables before recreating them; do not run it against a production database.
