-- CASE 11 | Агрегаттық функциялар, GROUP BY және HAVING
USE warehouse_management;
SELECT COUNT(*) AS product_count FROM products;
SELECT SUM(quantity) AS physical_units,SUM(reserved_quantity) AS reserved_units FROM warehouse_stock;
SELECT ROUND(AVG(unit_cost),2) AS average_cost,MIN(unit_cost) AS min_cost,MAX(unit_cost) AS max_cost FROM products;
SELECT status,COUNT(*) AS order_count FROM purchase_orders GROUP BY status ORDER BY order_count DESC;
SELECT w.warehouse_name,SUM(ws.quantity*p.unit_cost) AS inventory_value FROM warehouse_stock ws JOIN warehouses w ON w.warehouse_id=ws.warehouse_id JOIN products p ON p.product_id=ws.product_id GROUP BY w.warehouse_id,w.warehouse_name ORDER BY inventory_value DESC;
SELECT c.category_name,ROUND(AVG(p.unit_cost),2) AS average_cost FROM categories c JOIN products p ON p.category_id=c.category_id GROUP BY c.category_id,c.category_name HAVING AVG(p.unit_cost)>10000;
SELECT s.supplier_name,s.rating,COUNT(p.product_id) AS product_count FROM suppliers s JOIN products p ON p.supplier_id=s.supplier_id WHERE s.rating>=4 GROUP BY s.supplier_id,s.supplier_name,s.rating HAVING COUNT(p.product_id)>=1 ORDER BY s.rating DESC;
SELECT movement_type,COUNT(*) AS events,SUM(quantity) AS total_units FROM stock_movements GROUP BY movement_type ORDER BY total_units DESC;
