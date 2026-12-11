-- Safe DML demonstration for CASE 11
USE warehouse_management;
START TRANSACTION;
UPDATE suppliers SET rating = LEAST(5.00, rating + 0.05) WHERE supplier_id=1;
UPDATE products SET reorder_level = reorder_level + 2 WHERE product_id=3;
-- Demonstration DELETE on a deliberately temporary row:
CREATE TEMPORARY TABLE delete_demo (id INT PRIMARY KEY, note VARCHAR(50));
INSERT INTO delete_demo VALUES (1,'temporary example');
DELETE FROM delete_demo WHERE id=1;
ALTER TABLE delete_demo ADD COLUMN processed BOOLEAN DEFAULT FALSE;
ALTER TABLE delete_demo ADD COLUMN created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
DROP TEMPORARY TABLE delete_demo;
ROLLBACK;
-- ROLLBACK restores the two UPDATE operations.
