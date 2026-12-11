-- CASE 11 | SELECT негізгі сұраныстары
USE warehouse_management;
SELECT warehouse_id,warehouse_name,city,warehouse_type,capacity_units FROM warehouses ORDER BY city;
SELECT sku,product_name,unit,unit_cost FROM products WHERE is_active=TRUE ORDER BY product_name;
SELECT p.sku,p.product_name,c.category_name,s.supplier_name FROM products p JOIN categories c ON c.category_id=p.category_id JOIN suppliers s ON s.supplier_id=p.supplier_id ORDER BY c.category_name,p.product_name;
SELECT w.warehouse_name,e.first_name,e.last_name,e.job_title FROM employees e JOIN warehouses w ON w.warehouse_id=e.warehouse_id ORDER BY w.warehouse_name,e.last_name;
SELECT w.warehouse_name,p.sku,p.product_name,ws.quantity,ws.reserved_quantity,ws.quantity-ws.reserved_quantity AS available_qty FROM warehouse_stock ws JOIN warehouses w ON w.warehouse_id=ws.warehouse_id JOIN products p ON p.product_id=ws.product_id ORDER BY w.warehouse_name,p.product_name;
SELECT purchase_order_id,order_date,expected_date,status FROM purchase_orders ORDER BY order_date DESC;
