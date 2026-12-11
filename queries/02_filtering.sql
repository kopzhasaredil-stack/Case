-- CASE 11 | Filtering patterns: WHERE, BETWEEN, IN, LIKE, ORDER BY, LIMIT
USE warehouse_management;
SELECT sku,product_name,unit_cost FROM products WHERE unit_cost BETWEEN 10000 AND 100000 ORDER BY unit_cost DESC;
SELECT p.product_name,c.category_name FROM products p JOIN categories c ON c.category_id=p.category_id WHERE c.category_name IN ('Electronics','Accessories');
SELECT sku,product_name FROM products WHERE product_name LIKE '%Laptop%';
SELECT warehouse_name,city FROM warehouses WHERE is_active=TRUE AND city IN ('Almaty','Astana');
SELECT purchase_order_id,status,expected_date FROM purchase_orders WHERE status IN ('SENT','PARTIAL') ORDER BY expected_date;
SELECT sku,product_name,unit_cost FROM products ORDER BY unit_cost DESC LIMIT 5;
SELECT w.warehouse_name,p.sku,p.product_name,ws.quantity-ws.reserved_quantity AS available_qty,p.reorder_level FROM warehouse_stock ws JOIN warehouses w ON w.warehouse_id=ws.warehouse_id JOIN products p ON p.product_id=ws.product_id WHERE ws.quantity-ws.reserved_quantity<=p.reorder_level ORDER BY available_qty;
SELECT movement_type,quantity,movement_date,reference_code FROM stock_movements WHERE movement_date>='2026-11-01' AND movement_date<'2026-12-01' ORDER BY movement_date DESC;
