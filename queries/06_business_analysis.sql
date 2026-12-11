-- CASE 11 | Management KPIs and business analysis
USE warehouse_management;
-- Total stock value
SELECT ROUND(SUM(ws.quantity*p.unit_cost),2) AS total_inventory_value FROM warehouse_stock ws JOIN products p ON p.product_id=ws.product_id;
-- Warehouse inventory profile
SELECT w.warehouse_name,SUM(ws.quantity) AS physical_units,SUM(ws.reserved_quantity) AS reserved_units,SUM((ws.quantity-ws.reserved_quantity)*p.unit_cost) AS available_value,SUM(ws.quantity*p.unit_cost) AS inventory_value FROM warehouse_stock ws JOIN warehouses w ON w.warehouse_id=ws.warehouse_id JOIN products p ON p.product_id=ws.product_id GROUP BY w.warehouse_id,w.warehouse_name ORDER BY inventory_value DESC;
-- Reorder alerts
SELECT w.warehouse_name,p.sku,p.product_name,ws.quantity-ws.reserved_quantity AS available_qty,p.reorder_level,p.reorder_level-(ws.quantity-ws.reserved_quantity) AS suggested_gap FROM warehouse_stock ws JOIN warehouses w ON w.warehouse_id=ws.warehouse_id JOIN products p ON p.product_id=ws.product_id WHERE ws.quantity-ws.reserved_quantity<=p.reorder_level ORDER BY suggested_gap DESC;
-- Deadstock: no movement in 90 days
SELECT p.product_id,p.sku,p.product_name,MAX(sm.movement_date) AS last_movement FROM products p LEFT JOIN stock_movements sm ON sm.product_id=p.product_id GROUP BY p.product_id,p.sku,p.product_name HAVING last_movement IS NULL OR last_movement<DATE_SUB(CURDATE(),INTERVAL 90 DAY);
-- Supplier scorecard
SELECT s.supplier_name,s.rating,COUNT(DISTINCT p.product_id) AS product_range,ROUND(AVG(p.unit_cost),2) AS average_catalog_cost FROM suppliers s LEFT JOIN products p ON p.supplier_id=s.supplier_id GROUP BY s.supplier_id,s.supplier_name,s.rating ORDER BY s.rating DESC;
-- Damaged receipt ratio
SELECT s.supplier_name,SUM(gri.received_quantity) AS received_units,SUM(gri.damaged_quantity) AS damaged_units,ROUND(100*SUM(gri.damaged_quantity)/NULLIF(SUM(gri.received_quantity),0),2) AS damaged_pct FROM suppliers s JOIN purchase_orders po ON po.supplier_id=s.supplier_id JOIN goods_receipts gr ON gr.purchase_order_id=po.purchase_order_id JOIN goods_receipt_items gri ON gri.receipt_id=gr.receipt_id GROUP BY s.supplier_id,s.supplier_name ORDER BY damaged_pct DESC;
-- Transfer fulfilment
SELECT st.transfer_id,wf.warehouse_name AS origin,wt.warehouse_name AS destination,st.status,SUM(sti.quantity) AS sent_units,SUM(sti.received_quantity) AS received_units FROM stock_transfers st JOIN warehouses wf ON wf.warehouse_id=st.from_warehouse_id JOIN warehouses wt ON wt.warehouse_id=st.to_warehouse_id JOIN stock_transfer_items sti ON sti.transfer_id=st.transfer_id GROUP BY st.transfer_id,wf.warehouse_name,wt.warehouse_name,st.status;
