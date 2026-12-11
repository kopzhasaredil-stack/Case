# ERD — Warehouse Management System

Төмендегі Mermaid ER диаграммасы 15 негізгі SQL кестесінің PK/FK байланыстарын көрсетеді.

```mermaid
erDiagram
    WAREHOUSES ||--o{ WAREHOUSE_LOCATIONS : contains
    WAREHOUSES ||--o{ EMPLOYEES : employs
    WAREHOUSES ||--o{ WAREHOUSE_STOCK : stores
    WAREHOUSES ||--o{ STOCK_MOVEMENTS : logs
    WAREHOUSES ||--o{ PURCHASE_ORDERS : receives_for
    WAREHOUSES ||--o{ GOODS_RECEIPTS : receives
    WAREHOUSES ||--o{ STOCK_TRANSFERS : sends
    WAREHOUSES ||--o{ STOCK_TRANSFERS : receives
    WAREHOUSES ||--o{ INVENTORY_CHECKS : audits

    CATEGORIES ||--o{ PRODUCTS : classifies
    SUPPLIERS ||--o{ PRODUCTS : supplies
    PRODUCTS ||--o{ WAREHOUSE_STOCK : has
    WAREHOUSE_LOCATIONS ||--o{ WAREHOUSE_STOCK : locates
    PRODUCTS ||--o{ STOCK_MOVEMENTS : movement
    EMPLOYEES ||--o{ STOCK_MOVEMENTS : performs

    SUPPLIERS ||--o{ PURCHASE_ORDERS : receives
    EMPLOYEES ||--o{ PURCHASE_ORDERS : creates
    PURCHASE_ORDERS ||--o{ PURCHASE_ORDER_ITEMS : contains
    PRODUCTS ||--o{ PURCHASE_ORDER_ITEMS : ordered

    PURCHASE_ORDERS ||--o{ GOODS_RECEIPTS : fulfilled_by
    EMPLOYEES ||--o{ GOODS_RECEIPTS : accepts
    GOODS_RECEIPTS ||--o{ GOODS_RECEIPT_ITEMS : includes
    PRODUCTS ||--o{ GOODS_RECEIPT_ITEMS : received
    WAREHOUSE_LOCATIONS ||--o{ GOODS_RECEIPT_ITEMS : stored_at

    EMPLOYEES ||--o{ STOCK_TRANSFERS : requests
    EMPLOYEES ||--o{ STOCK_TRANSFERS : approves
    STOCK_TRANSFERS ||--o{ STOCK_TRANSFER_ITEMS : contains
    PRODUCTS ||--o{ STOCK_TRANSFER_ITEMS : transferred

    EMPLOYEES ||--o{ INVENTORY_CHECKS : performs
    PRODUCTS ||--o{ INVENTORY_CHECKS : counted

    WAREHOUSES {
      int warehouse_id PK
      varchar warehouse_name
      varchar city
      int capacity_units
    }
    WAREHOUSE_LOCATIONS {
      int location_id PK
      int warehouse_id FK
      varchar zone_code
      varchar aisle
      varchar rack
      varchar shelf
    }
    CATEGORIES {
      int category_id PK
      varchar category_name
    }
    SUPPLIERS {
      int supplier_id PK
      varchar supplier_name
      decimal rating
    }
    PRODUCTS {
      int product_id PK
      varchar sku
      int category_id FK
      int supplier_id FK
      decimal unit_cost
      int reorder_level
    }
    EMPLOYEES {
      int employee_id PK
      int warehouse_id FK
      varchar email
      varchar job_title
    }
    WAREHOUSE_STOCK {
      int stock_id PK
      int warehouse_id FK
      int product_id FK
      int location_id FK
      int quantity
      int reserved_quantity
    }
    STOCK_MOVEMENTS {
      bigint movement_id PK
      int warehouse_id FK
      int product_id FK
      int employee_id FK
      varchar movement_type
      int quantity
    }
    PURCHASE_ORDERS {
      int purchase_order_id PK
      int supplier_id FK
      int warehouse_id FK
      int ordered_by FK
      date order_date
      varchar status
    }
    PURCHASE_ORDER_ITEMS {
      int po_item_id PK
      int purchase_order_id FK
      int product_id FK
      int ordered_quantity
      decimal unit_price
    }
    GOODS_RECEIPTS {
      int receipt_id PK
      int purchase_order_id FK
      int warehouse_id FK
      int received_by FK
      varchar receipt_number
    }
    GOODS_RECEIPT_ITEMS {
      int receipt_item_id PK
      int receipt_id FK
      int product_id FK
      int location_id FK
      int received_quantity
      int damaged_quantity
    }
    STOCK_TRANSFERS {
      int transfer_id PK
      int from_warehouse_id FK
      int to_warehouse_id FK
      int requested_by FK
      int approved_by FK
      varchar status
    }
    STOCK_TRANSFER_ITEMS {
      int transfer_item_id PK
      int transfer_id FK
      int product_id FK
      int quantity
      int received_quantity
    }
    INVENTORY_CHECKS {
      int inventory_check_id PK
      int warehouse_id FK
      int product_id FK
      int employee_id FK
      int system_quantity
      int counted_quantity
      int difference_qty
    }
```

## Негізгі логика
- Бір қоймада бірнеше сақтау орны, қызметкер және қор жазбасы болуы мүмкін.
- Өнім бір санатқа және бір негізгі жеткізушіге байланысты.
- Сатып алу тапсырысы, қабылдау және ауыстыру құжаттары позиция кестелері арқылы бірнеше өнімге сілтеме жасайды.
- Түгендеу әр қойма, өнім және қызметкер бойынша жүйелік және нақты санды салыстырады.
