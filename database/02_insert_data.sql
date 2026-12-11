-- CASE 11 жобасына арналған үлгілік және кеңейтілетін тестілік деректер
USE warehouse_management;

INSERT INTO warehouses (warehouse_name,city,address,warehouse_type,capacity_units) VALUES
('Almaty Central','Almaty','Industrialnaya 12','CENTRAL',50000),
('Astana Regional','Astana','Logistics Ave 8','REGIONAL',25000),
('Shymkent Regional','Shymkent','Warehouse St 5','REGIONAL',18000);

INSERT INTO categories (category_name,description) VALUES
('Electronics','Electronic devices'),('Home appliances','Household equipment'),
('Office supplies','Office and stationery'),('Furniture','Office furniture'),
('Accessories','Computer and phone accessories');

INSERT INTO suppliers (supplier_name,contact_person,phone,email,city,rating) VALUES
('TechSupply KZ','A. Omarov','+7-700-111-2233','sales@techsupply.kz','Almaty',4.70),
('Global Distribution','M. Kim','+7-701-222-3344','info@globaldist.kz','Astana',4.40),
('OfficeMarket','D. Sadykova','+7-702-333-4455','orders@officemarket.kz','Shymkent',4.20),
('Smart Logistics','N. Lee','+7-705-444-5566','hello@smartlog.kz','Almaty',4.85);

INSERT INTO products (sku,product_name,category_id,supplier_id,unit,unit_cost,reorder_level) VALUES
('EL-001','Laptop Pro 14',1,1,'pcs',420000,8),
('EL-002','Monitor 27 inch',1,1,'pcs',98000,12),
('EL-003','Wireless keyboard',1,4,'pcs',14500,20),
('HA-001','Coffee machine',2,2,'pcs',65000,6),
('HA-002','Air purifier',2,2,'pcs',89000,5),
('OF-001','A4 paper box',3,3,'box',3200,30),
('OF-002','Laser toner',3,3,'pcs',18500,15),
('FU-001','Office chair',4,4,'pcs',54000,10),
('AC-001','USB-C hub',5,1,'pcs',12500,18),
('AC-002','Laptop bag',5,4,'pcs',9500,15);

INSERT INTO employees (warehouse_id,first_name,last_name,job_title,email,hire_date,salary) VALUES
(1,'Edil','Kopzhasar','Warehouse Manager','edil.manager@example.com','2023-02-01',450000),
(1,'Aruzhan','Nurlan','Inventory Clerk','aruzhan.clerk@example.com','2024-04-12',280000),
(2,'Dias','Bek','Warehouse Supervisor','dias.supervisor@example.com','2022-08-15',380000),
(3,'Madina','Serik','Inventory Clerk','madina.clerk@example.com','2024-01-10',270000);

INSERT INTO warehouse_locations (warehouse_id,zone_code,aisle,rack,shelf,max_capacity) VALUES
(1,'A','01','R01','S01',500),(1,'A','01','R01','S02',500),
(1,'B','02','R03','S01',700),(2,'A','01','R01','S01',400),
(2,'B','02','R02','S01',400),(3,'A','01','R01','S01',350);

INSERT INTO warehouse_stock (warehouse_id,product_id,location_id,quantity,reserved_quantity,last_counted_at) VALUES
(1,1,1,25,2,'2026-11-30'),(1,2,1,40,3,'2026-11-30'),
(1,3,2,12,1,'2026-11-30'),(1,4,2,18,0,'2026-11-30'),
(1,5,3,4,0,'2026-11-30'),(1,6,3,100,5,'2026-11-30'),
(1,7,3,9,0,'2026-11-30'),(2,1,4,8,1,'2026-11-29'),
(2,8,5,16,2,'2026-11-29'),(2,9,4,30,0,'2026-11-29'),
(3,2,6,6,0,'2026-11-28'),(3,10,6,22,1,'2026-11-28');

INSERT INTO purchase_orders (supplier_id,warehouse_id,ordered_by,order_date,expected_date,status,notes) VALUES
(1,1,1,'2026-11-01','2026-11-08','RECEIVED','Monthly electronics replenishment'),
(2,2,3,'2026-11-05','2026-11-14','PARTIAL','Appliance replenishment'),
(3,1,2,'2026-11-10','2026-11-17','SENT','Office supplies'),
(4,3,4,'2026-11-15','2026-11-22','RECEIVED','Accessories and furniture');

INSERT INTO purchase_order_items (purchase_order_id,product_id,ordered_quantity,unit_price) VALUES
(1,1,20,415000),(1,2,30,96000),(1,3,40,14000),
(2,4,15,64000),(2,5,10,87000),(3,6,100,3100),
(3,7,25,18000),(4,8,20,53000),(4,10,30,9200);

INSERT INTO goods_receipts (purchase_order_id,warehouse_id,received_by,receipt_date,receipt_number,status) VALUES
(1,1,2,'2026-11-08 10:30:00','GR-2026-001','ACCEPTED'),
(2,2,3,'2026-11-14 12:00:00','GR-2026-002','PARTIAL'),
(4,3,4,'2026-11-22 09:15:00','GR-2026-003','ACCEPTED');

INSERT INTO goods_receipt_items (receipt_id,product_id,location_id,received_quantity,damaged_quantity) VALUES
(1,1,1,20,0),(1,2,1,30,1),(1,3,2,40,0),
(2,4,4,10,0),(2,5,5,6,1),(3,8,6,20,0),(3,10,6,30,0);

INSERT INTO stock_movements (warehouse_id,product_id,employee_id,movement_type,quantity,movement_date,reference_code,notes) VALUES
(1,1,2,'RECEIPT',20,'2026-11-08 10:35:00','GR-2026-001','Supplier delivery'),
(1,2,2,'RECEIPT',30,'2026-11-08 10:36:00','GR-2026-001','Supplier delivery'),
(1,6,2,'ISSUE',15,'2026-11-12 14:00:00','ISS-101','Internal issue'),
(2,4,3,'RECEIPT',10,'2026-11-14 12:05:00','GR-2026-002','Partial delivery'),
(3,8,4,'RECEIPT',20,'2026-11-22 09:20:00','GR-2026-003','Supplier delivery'),
(1,5,1,'ADJUSTMENT',2,'2026-11-25 16:00:00','ADJ-011','Inventory correction');

INSERT INTO stock_transfers (from_warehouse_id,to_warehouse_id,requested_by,approved_by,transfer_date,status,notes) VALUES
(1,2,2,1,'2026-11-26','COMPLETED','Rebalance laptop stock'),
(2,3,3,1,'2026-11-27','IN_TRANSIT','Move office chairs');

INSERT INTO stock_transfer_items (transfer_id,product_id,quantity,received_quantity) VALUES
(1,1,5,5),(1,2,8,8),(2,8,4,0);

INSERT INTO inventory_checks (warehouse_id,product_id,employee_id,check_date,system_quantity,counted_quantity,notes) VALUES
(1,1,2,'2026-11-30',25,24,'One unit discrepancy'),
(1,5,2,'2026-11-30',4,4,'Matched'),
(2,8,3,'2026-11-29',16,15,'Damaged package found'),
(3,2,4,'2026-11-28',6,6,'Matched');

-- Қосымша көлемді деректер генераторы: тауар қозғалысының 120 қосымша жазбасын жасайды.
-- Көбірек тестілік дерек қажет болса, үлгілік жазбалардан кейін бір рет орындаңыз.
DELIMITER //
CREATE PROCEDURE generate_demo_movements()
BEGIN
  DECLARE i INT DEFAULT 1;
  WHILE i <= 120 DO
    INSERT INTO stock_movements
      (warehouse_id, product_id, employee_id, movement_type, quantity,
       movement_date, reference_code, notes)
    VALUES
      (1 + MOD(i,3), 1 + MOD(i,10), 1 + MOD(i,4),
       CASE MOD(i,4) WHEN 0 THEN 'RECEIPT' WHEN 1 THEN 'ISSUE'
         WHEN 2 THEN 'TRANSFER_IN' ELSE 'ADJUSTMENT' END,
       1 + MOD(i,25),
       DATE_ADD('2026-09-01 08:00:00', INTERVAL i DAY),
       CONCAT('AUTO-', LPAD(i,4,'0')), 'Generated practice movement');
    SET i = i + 1;
  END WHILE;
END//
DELIMITER ;
CALL generate_demo_movements();
DROP PROCEDURE generate_demo_movements;
