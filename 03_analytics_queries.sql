USE warehouse_management;
-- Filtering
SELECT warehouse_id,warehouse_name,city FROM warehouses WHERE is_active=TRUE ORDER BY city;
SELECT sku,product_name,unit_cost FROM products WHERE unit_cost BETWEEN 10000 AND 100000 ORDER BY unit_cost DESC;
SELECT p.product_name,c.category_name FROM products p JOIN categories c ON c.category_id=p.category_id WHERE c.category_name IN('Electronics','Accessories');
SELECT product_id,product_name FROM products WHERE product_name LIKE '%Laptop%';
SELECT sku,product_name FROM products WHERE NOT is_active;
SELECT p.sku,p.product_name,ws.quantity,ws.reserved_quantity,(ws.quantity-ws.reserved_quantity) AS available_qty FROM warehouse_stock ws JOIN products p ON p.product_id=ws.product_id WHERE(ws.quantity-ws.reserved_quantity)<=p.reorder_level AND ws.quantity>0 ORDER BY available_qty;
SELECT movement_id,movement_type,quantity,movement_date FROM stock_movements WHERE movement_date BETWEEN '2026-11-01' AND '2026-12-01' AND movement_type IN('RECEIPT','ISSUE') ORDER BY movement_date DESC LIMIT 20;
SELECT product_name,unit_cost FROM products WHERE unit_cost>0 ORDER BY unit_cost DESC LIMIT 5;
-- Aggregation
SELECT COUNT(*) AS product_count FROM products;
SELECT SUM(quantity) AS total_units FROM warehouse_stock;
SELECT AVG(unit_cost) AS average_unit_cost FROM products;
SELECT MIN(unit_cost) AS min_cost,MAX(unit_cost) AS max_cost FROM products;
SELECT COUNT(*) AS movement_count,SUM(quantity) AS moved_units FROM stock_movements WHERE movement_date>='2026-11-01';
-- GROUP BY / HAVING
SELECT w.warehouse_name,SUM(ws.quantity*p.unit_cost) AS inventory_value FROM warehouse_stock ws JOIN warehouses w ON w.warehouse_id=ws.warehouse_id JOIN products p ON p.product_id=ws.product_id GROUP BY w.warehouse_id,w.warehouse_name HAVING SUM(ws.quantity*p.unit_cost)>100000;
SELECT s.supplier_name,COUNT(p.product_id) AS product_count FROM suppliers s LEFT JOIN products p ON p.supplier_id=s.supplier_id WHERE s.rating>=4 GROUP BY s.supplier_id,s.supplier_name HAVING COUNT(p.product_id)>=1;
SELECT movement_type,SUM(quantity) AS qty FROM stock_movements WHERE movement_date>='2026-11-01' GROUP BY movement_type HAVING SUM(quantity)>=5;
SELECT c.category_name,AVG(p.unit_cost) AS avg_cost FROM products p JOIN categories c ON c.category_id=p.category_id WHERE p.is_active=TRUE GROUP BY c.category_id,c.category_name HAVING AVG(p.unit_cost)>10000;
SELECT e.employee_id,CONCAT(e.first_name,' ',e.last_name) AS employee_name,COUNT(sm.movement_id) AS movements FROM employees e JOIN stock_movements sm ON sm.employee_id=e.employee_id WHERE sm.movement_date>='2026-09-01' GROUP BY e.employee_id,employee_name HAVING COUNT(sm.movement_id)>=1;
-- JOIN examples
SELECT p.product_name,c.category_name FROM products p INNER JOIN categories c ON c.category_id=p.category_id;
SELECT w.warehouse_name,ws.product_id,ws.quantity FROM warehouses w LEFT JOIN warehouse_stock ws ON ws.warehouse_id=w.warehouse_id;
SELECT p.product_name,ws.quantity FROM warehouse_stock ws RIGHT JOIN products p ON p.product_id=ws.product_id;
SELECT w.warehouse_id,w.warehouse_name,ws.stock_id FROM warehouses w LEFT JOIN warehouse_stock ws ON ws.warehouse_id=w.warehouse_id UNION SELECT w.warehouse_id,w.warehouse_name,ws.stock_id FROM warehouses w RIGHT JOIN warehouse_stock ws ON ws.warehouse_id=w.warehouse_id;
SELECT w.warehouse_name,p.product_name,ws.quantity FROM warehouse_stock ws JOIN warehouses w ON w.warehouse_id=ws.warehouse_id JOIN products p ON p.product_id=ws.product_id;
SELECT po.purchase_order_id,s.supplier_name,p.product_name,poi.ordered_quantity,poi.unit_price FROM purchase_orders po JOIN suppliers s ON s.supplier_id=po.supplier_id JOIN purchase_order_items poi ON poi.purchase_order_id=po.purchase_order_id JOIN products p ON p.product_id=poi.product_id;
SELECT gr.receipt_number,w.warehouse_name,e.last_name,p.product_name,gri.received_quantity,gri.damaged_quantity FROM goods_receipts gr JOIN warehouses w ON w.warehouse_id=gr.warehouse_id JOIN employees e ON e.employee_id=gr.received_by JOIN goods_receipt_items gri ON gri.receipt_id=gr.receipt_id JOIN products p ON p.product_id=gri.product_id;
SELECT st.transfer_id,wf.warehouse_name AS from_wh,wt.warehouse_name AS to_wh,p.product_name,sti.quantity,st.status FROM stock_transfers st JOIN warehouses wf ON wf.warehouse_id=st.from_warehouse_id JOIN warehouses wt ON wt.warehouse_id=st.to_warehouse_id JOIN stock_transfer_items sti ON sti.transfer_id=st.transfer_id JOIN products p ON p.product_id=sti.product_id;
-- CASE
SELECT p.product_name,ws.quantity,p.reorder_level,CASE WHEN ws.quantity=0 THEN 'OUT OF STOCK' WHEN ws.quantity<=p.reorder_level THEN 'REORDER' ELSE 'SUFFICIENT' END AS stock_status FROM warehouse_stock ws JOIN products p ON p.product_id=ws.product_id;
SELECT supplier_name,rating,CASE WHEN rating>=4.7 THEN 'A' WHEN rating>=4.3 THEN 'B' ELSE 'C' END AS supplier_segment FROM suppliers;
SELECT purchase_order_id,status,CASE status WHEN 'RECEIVED' THEN 'Completed' WHEN 'PARTIAL' THEN 'Needs follow-up' WHEN 'SENT' THEN 'Waiting delivery' ELSE 'In process' END AS status_label FROM purchase_orders;
SELECT inventory_check_id,system_quantity,counted_quantity,difference_qty,CASE WHEN difference_qty=0 THEN 'MATCH' WHEN difference_qty<0 THEN 'SHORTAGE' ELSE 'SURPLUS' END AS audit_result FROM inventory_checks;
-- Data management examples
UPDATE suppliers SET rating=4.75 WHERE supplier_id=1;
UPDATE products SET reorder_level=25 WHERE product_id=3;
-- DELETE FROM purchase_orders WHERE purchase_order_id=9999 AND status='CANCELLED';
ALTER TABLE products ADD COLUMN barcode VARCHAR(50) NULL;
ALTER TABLE products ADD COLUMN last_price_review DATE NULL;
CREATE TABLE IF NOT EXISTS temp_import_stage(row_id INT PRIMARY KEY,raw_sku VARCHAR(40));
DROP TABLE temp_import_stage;
-- Executive KPI
SELECT ROUND(SUM(ws.quantity*p.unit_cost),2) AS total_inventory_value FROM warehouse_stock ws JOIN products p ON p.product_id=ws.product_id;
SELECT p.product_id,p.product_name,MAX(sm.movement_date) AS last_movement FROM products p LEFT JOIN stock_movements sm ON sm.product_id=p.product_id GROUP BY p.product_id,p.product_name HAVING last_movement IS NULL OR last_movement<DATE_SUB(CURDATE(),INTERVAL 90 DAY);
SELECT s.supplier_name,s.rating,COUNT(DISTINCT p.product_id) AS product_range FROM suppliers s LEFT JOIN products p ON p.supplier_id=s.supplier_id GROUP BY s.supplier_id,s.supplier_name,s.rating ORDER BY s.rating DESC,product_range DESC;
