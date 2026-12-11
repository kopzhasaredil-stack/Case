-- CASE 11 | JOIN арқылы кестелерді байланыстыру мысалдары
USE warehouse_management;
SELECT p.product_name,c.category_name FROM products p INNER JOIN categories c ON c.category_id=p.category_id;
SELECT w.warehouse_name,ws.product_id,ws.quantity FROM warehouses w LEFT JOIN warehouse_stock ws ON ws.warehouse_id=w.warehouse_id;
SELECT p.product_name,ws.quantity FROM warehouse_stock ws RIGHT JOIN products p ON p.product_id=ws.product_id;
-- MySQL жүйесіндегі FULL OUTER JOIN баламасы: LEFT JOIN және RIGHT JOIN нәтижелерін UNION арқылы біріктіру
SELECT w.warehouse_id,w.warehouse_name,ws.stock_id FROM warehouses w LEFT JOIN warehouse_stock ws ON ws.warehouse_id=w.warehouse_id UNION SELECT w.warehouse_id,w.warehouse_name,ws.stock_id FROM warehouses w RIGHT JOIN warehouse_stock ws ON ws.warehouse_id=w.warehouse_id;
SELECT w.warehouse_name,p.product_name,ws.quantity,p.unit_cost,ws.quantity*p.unit_cost AS line_value FROM warehouse_stock ws JOIN warehouses w ON w.warehouse_id=ws.warehouse_id JOIN products p ON p.product_id=ws.product_id;
SELECT po.purchase_order_id,s.supplier_name,p.product_name,poi.ordered_quantity,poi.unit_price FROM purchase_orders po JOIN suppliers s ON s.supplier_id=po.supplier_id JOIN purchase_order_items poi ON poi.purchase_order_id=po.purchase_order_id JOIN products p ON p.product_id=poi.product_id;
SELECT gr.receipt_number,w.warehouse_name,e.last_name,p.product_name,gri.received_quantity,gri.damaged_quantity FROM goods_receipts gr JOIN warehouses w ON w.warehouse_id=gr.warehouse_id JOIN employees e ON e.employee_id=gr.received_by JOIN goods_receipt_items gri ON gri.receipt_id=gr.receipt_id JOIN products p ON p.product_id=gri.product_id;
SELECT st.transfer_id,wf.warehouse_name AS origin,wt.warehouse_name AS destination,p.product_name,sti.quantity,sti.received_quantity,st.status FROM stock_transfers st JOIN warehouses wf ON wf.warehouse_id=st.from_warehouse_id JOIN warehouses wt ON wt.warehouse_id=st.to_warehouse_id JOIN stock_transfer_items sti ON sti.transfer_id=st.transfer_id JOIN products p ON p.product_id=sti.product_id;
