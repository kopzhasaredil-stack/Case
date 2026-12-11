-- CASE 11: WAREHOUSE MANAGEMENT SYSTEM
-- DBMS: MySQL 8.0+
-- Student: Копжасар Еділ | Group: 26 Lab
CREATE DATABASE IF NOT EXISTS warehouse_management
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE warehouse_management;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS inventory_checks, stock_transfer_items, stock_transfers,
 goods_receipt_items, goods_receipts, purchase_order_items, purchase_orders,
 stock_movements, warehouse_stock, warehouse_locations, employees, suppliers,
 products, categories, warehouses;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE warehouses (
  warehouse_id INT AUTO_INCREMENT PRIMARY KEY,
  warehouse_name VARCHAR(100) NOT NULL,
  city VARCHAR(80) NOT NULL,
  address VARCHAR(200) NOT NULL,
  warehouse_type ENUM('CENTRAL','REGIONAL','COLD') NOT NULL DEFAULT 'REGIONAL',
  capacity_units INT NOT NULL CHECK (capacity_units > 0),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouse_locations (
  location_id INT AUTO_INCREMENT PRIMARY KEY,
  warehouse_id INT NOT NULL,
  zone_code VARCHAR(20) NOT NULL,
  aisle VARCHAR(10) NOT NULL,
  rack VARCHAR(10) NOT NULL,
  shelf VARCHAR(10) NOT NULL,
  max_capacity INT NOT NULL CHECK (max_capacity > 0),
  UNIQUE (warehouse_id, zone_code, aisle, rack, shelf),
  CONSTRAINT fk_location_warehouse FOREIGN KEY (warehouse_id)
    REFERENCES warehouses(warehouse_id)
);

CREATE TABLE categories (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  category_name VARCHAR(80) NOT NULL UNIQUE,
  description VARCHAR(255),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
  supplier_id INT AUTO_INCREMENT PRIMARY KEY,
  supplier_name VARCHAR(120) NOT NULL,
  contact_person VARCHAR(100),
  phone VARCHAR(30),
  email VARCHAR(120) UNIQUE,
  city VARCHAR(80),
  rating DECIMAL(3,2) DEFAULT 0 CHECK (rating BETWEEN 0 AND 5),
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  sku VARCHAR(40) NOT NULL UNIQUE,
  product_name VARCHAR(150) NOT NULL,
  category_id INT NOT NULL,
  supplier_id INT NOT NULL,
  unit VARCHAR(20) NOT NULL DEFAULT 'pcs',
  unit_cost DECIMAL(12,2) NOT NULL CHECK (unit_cost >= 0),
  reorder_level INT NOT NULL DEFAULT 10 CHECK (reorder_level >= 0),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(category_id),
  FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

CREATE TABLE employees (
  employee_id INT AUTO_INCREMENT PRIMARY KEY,
  warehouse_id INT NOT NULL,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  job_title VARCHAR(80) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  hire_date DATE NOT NULL,
  salary DECIMAL(12,2) NOT NULL CHECK (salary >= 0),
  is_active BOOLEAN DEFAULT TRUE,
  FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);

CREATE TABLE warehouse_stock (
  stock_id INT AUTO_INCREMENT PRIMARY KEY,
  warehouse_id INT NOT NULL,
  product_id INT NOT NULL,
  location_id INT NOT NULL,
  quantity INT NOT NULL DEFAULT 0 CHECK (quantity >= 0),
  reserved_quantity INT NOT NULL DEFAULT 0 CHECK (reserved_quantity >= 0),
  last_counted_at DATE,
  UNIQUE (warehouse_id, product_id, location_id),
  FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id),
  FOREIGN KEY (location_id) REFERENCES warehouse_locations(location_id)
);

CREATE TABLE stock_movements (
  movement_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  warehouse_id INT NOT NULL,
  product_id INT NOT NULL,
  employee_id INT NOT NULL,
  movement_type ENUM('RECEIPT','ISSUE','TRANSFER_IN','TRANSFER_OUT','ADJUSTMENT') NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  movement_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  reference_code VARCHAR(50),
  notes VARCHAR(255),
  FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id),
  FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
  INDEX idx_movement_date (movement_date),
  INDEX idx_movement_product (product_id)
);

CREATE TABLE purchase_orders (
  purchase_order_id INT AUTO_INCREMENT PRIMARY KEY,
  supplier_id INT NOT NULL,
  warehouse_id INT NOT NULL,
  ordered_by INT NOT NULL,
  order_date DATE NOT NULL,
  expected_date DATE,
  status ENUM('DRAFT','SENT','PARTIAL','RECEIVED','CANCELLED') DEFAULT 'DRAFT',
  notes VARCHAR(255),
  FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id),
  FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
  FOREIGN KEY (ordered_by) REFERENCES employees(employee_id)
);

CREATE TABLE purchase_order_items (
  po_item_id INT AUTO_INCREMENT PRIMARY KEY,
  purchase_order_id INT NOT NULL,
  product_id INT NOT NULL,
  ordered_quantity INT NOT NULL CHECK (ordered_quantity > 0),
  unit_price DECIMAL(12,2) NOT NULL CHECK (unit_price >= 0),
  UNIQUE (purchase_order_id, product_id),
  FOREIGN KEY (purchase_order_id) REFERENCES purchase_orders(purchase_order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE goods_receipts (
  receipt_id INT AUTO_INCREMENT PRIMARY KEY,
  purchase_order_id INT NOT NULL,
  warehouse_id INT NOT NULL,
  received_by INT NOT NULL,
  receipt_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  receipt_number VARCHAR(40) NOT NULL UNIQUE,
  status ENUM('ACCEPTED','PARTIAL','REJECTED') DEFAULT 'ACCEPTED',
  FOREIGN KEY (purchase_order_id) REFERENCES purchase_orders(purchase_order_id),
  FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
  FOREIGN KEY (received_by) REFERENCES employees(employee_id)
);

CREATE TABLE goods_receipt_items (
  receipt_item_id INT AUTO_INCREMENT PRIMARY KEY,
  receipt_id INT NOT NULL,
  product_id INT NOT NULL,
  location_id INT NOT NULL,
  received_quantity INT NOT NULL CHECK (received_quantity > 0),
  damaged_quantity INT NOT NULL DEFAULT 0 CHECK (damaged_quantity >= 0),
  FOREIGN KEY (receipt_id) REFERENCES goods_receipts(receipt_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id),
  FOREIGN KEY (location_id) REFERENCES warehouse_locations(location_id)
);

CREATE TABLE stock_transfers (
  transfer_id INT AUTO_INCREMENT PRIMARY KEY,
  from_warehouse_id INT NOT NULL,
  to_warehouse_id INT NOT NULL,
  requested_by INT NOT NULL,
  approved_by INT,
  transfer_date DATE NOT NULL,
  status ENUM('REQUESTED','APPROVED','IN_TRANSIT','COMPLETED','CANCELLED') DEFAULT 'REQUESTED',
  notes VARCHAR(255),
  CHECK (from_warehouse_id <> to_warehouse_id),
  FOREIGN KEY (from_warehouse_id) REFERENCES warehouses(warehouse_id),
  FOREIGN KEY (to_warehouse_id) REFERENCES warehouses(warehouse_id),
  FOREIGN KEY (requested_by) REFERENCES employees(employee_id),
  FOREIGN KEY (approved_by) REFERENCES employees(employee_id)
);

CREATE TABLE stock_transfer_items (
  transfer_item_id INT AUTO_INCREMENT PRIMARY KEY,
  transfer_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  received_quantity INT NOT NULL DEFAULT 0 CHECK (received_quantity >= 0),
  FOREIGN KEY (transfer_id) REFERENCES stock_transfers(transfer_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE inventory_checks (
  inventory_check_id INT AUTO_INCREMENT PRIMARY KEY,
  warehouse_id INT NOT NULL,
  product_id INT NOT NULL,
  employee_id INT NOT NULL,
  check_date DATE NOT NULL,
  system_quantity INT NOT NULL CHECK (system_quantity >= 0),
  counted_quantity INT NOT NULL CHECK (counted_quantity >= 0),
  difference_qty INT GENERATED ALWAYS AS (counted_quantity - system_quantity) STORED,
  notes VARCHAR(255),
  FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id),
  FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
