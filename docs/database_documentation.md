# Database Documentation

## Tables (15)

| Table | Purpose |
|---|---|
| warehouses | Central and regional warehouse master data |
| warehouse_locations | Zone, aisle, rack and shelf coordinates |
| categories | Product categories |
| suppliers | Supplier contacts and rating |
| products | SKU, category, supplier, unit cost and reorder level |
| employees | Warehouse employees and job roles |
| warehouse_stock | Physical and reserved stock by location |
| stock_movements | Receipt, issue, transfer and adjustment history |
| purchase_orders | Purchase order header |
| purchase_order_items | Purchase order lines |
| goods_receipts | Goods receipt header |
| goods_receipt_items | Received/damaged quantities and storage location |
| stock_transfers | Inter-warehouse transfer header |
| stock_transfer_items | Products and quantities in a transfer |
| inventory_checks | System quantity versus counted quantity |

## Core relationships
One warehouse has multiple locations, employees and stock records. One category and supplier can relate to multiple products. Purchase orders, receipts and transfers have separate line-item tables. Products are referenced by stock positions, movement records and audit rows.

## Data integrity
Primary keys identify records. Foreign keys enforce referential integrity. Unique rules protect SKUs, emails, receipt numbers, warehouse coordinates and document/product line pairs. Check rules enforce valid ratings, non-negative quantities and costs, positive movement quantities, and valid transfer/receipt quantities.

## Derived measures
- available_quantity = quantity - reserved_quantity
- inventory_value = quantity * unit_cost
- difference_qty = counted_quantity - system_quantity

## Run order
1. database/01_create_tables.sql
2. database/03_constraints.sql
3. database/02_insert_data.sql
4. SQL files in queries/.
