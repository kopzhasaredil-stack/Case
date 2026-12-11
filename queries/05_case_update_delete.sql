-- CASE 11 | CASE логикасы және DML/DDL командаларын қауіпсіз қолдану мысалдары
USE warehouse_management;
SELECT p.product_name,ws.quantity,ws.quantity-ws.reserved_quantity AS available_qty,p.reorder_level,CASE WHEN ws.quantity=0 THEN 'OUT OF STOCK' WHEN ws.quantity-ws.reserved_quantity<=p.reorder_level THEN 'REORDER' ELSE 'SUFFICIENT' END AS stock_status FROM warehouse_stock ws JOIN products p ON p.product_id=ws.product_id;
SELECT supplier_name,rating,CASE WHEN rating>=4.7 THEN 'A' WHEN rating>=4.3 THEN 'B' ELSE 'C' END AS supplier_segment FROM suppliers;
SELECT purchase_order_id,status,CASE status WHEN 'RECEIVED' THEN 'Completed' WHEN 'PARTIAL' THEN 'Follow-up' WHEN 'SENT' THEN 'Waiting' ELSE 'In progress' END AS status_label FROM purchase_orders;
SELECT inventory_check_id,difference_qty,CASE WHEN difference_qty=0 THEN 'MATCH' WHEN difference_qty<0 THEN 'SHORTAGE' ELSE 'SURPLUS' END AS audit_result FROM inventory_checks;
START TRANSACTION;
UPDATE suppliers SET rating=LEAST(5.00,rating+0.05) WHERE supplier_id=1;
UPDATE products SET reorder_level=reorder_level+2 WHERE product_id=3;
ROLLBACK;
CREATE TEMPORARY TABLE delete_demo(id INT PRIMARY KEY,note VARCHAR(40));
INSERT INTO delete_demo VALUES(1,'temporary row');
DELETE FROM delete_demo WHERE id=1;
SELECT COUNT(*) AS remaining_rows FROM delete_demo;
DROP TEMPORARY TABLE delete_demo;
CREATE TEMPORARY TABLE staging_example(row_id INT PRIMARY KEY,raw_sku VARCHAR(40));
ALTER TABLE staging_example ADD COLUMN status VARCHAR(20) DEFAULT 'NEW';
DROP TEMPORARY TABLE staging_example;
