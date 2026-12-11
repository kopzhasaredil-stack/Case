# CASE 11 — Warehouse Management System

**Орындаған:** Копжасар Еділ  
**Тексерген:** Зұпар А.М  
**Тобы:** 26 Lab  
**Пән:** SQL  
**DBMS:** MySQL 8.0+

## Толық жоба құрылымы

```text
Case/
├── README.md
├── sql/
│   ├── 01_schema.sql
│   ├── 02_seed_data.sql
│   ├── 03_analytics_queries.sql
│   └── 04_demo_dml.sql
└── docs/
    ├── START_HERE.txt
    ├── final_report.md
    ├── presentation.md
    └── erd.md
```

## Жоба туралы
Дистрибьюторлық компанияның орталық және өңірлік қоймаларындағы тауар қорын басқаруға арналған реляциялық деректер қоры. Модель қойма орындарын, санаттар мен жеткізушілерді, өнімдер мен қызметкерлерді, қор қалдықтары мен қозғалысын, сатып алу тапсырыстарын, тауар қабылдауын, қоймааралық ауыстыруды және түгендеуді қамтиды.

## Орындау тәртібі
MySQL Workbench немесе MySQL CLI ішінде келесі файлдарды ретімен орындаңыз:

1. `sql/01_schema.sql` — `warehouse_management` деректер қорын және 15 кестені жасайды.
2. `sql/02_seed_data.sql` — демонстрациялық тест деректерін енгізеді.
3. `sql/03_analytics_queries.sql` — аналитикалық SQL сұраныстарын іске қосады.

`sql/04_demo_dml.sql` файлын DML командаларын көрсету үшін тест деректер қорында бөлек орындаңыз. Соңында транзакция ROLLBACK болады. Schema скрипті жобаның кестелерін қайта жасайды, сондықтан production базасында орындамаңыз.

## SQL тақырыптары
- SELECT және сүзу: WHERE, BETWEEN, IN, LIKE, ORDER BY, LIMIT
- Агрегаттар: COUNT, SUM, AVG, MIN, MAX
- GROUP BY және HAVING
- INNER, LEFT, RIGHT JOIN және UNION арқылы FULL OUTER JOIN баламасы
- Көп кестелі JOIN
- CASE WHEN
- UPDATE, DELETE, ALTER TABLE, DROP TABLE мысалдары
- Қор құны, азайған қалдық, deadstock және жеткізушілер рейтингі KPI

## Құжаттама
- [Толық есеп — final_report.md](docs/final_report.md)
- [Қорғау презентациясының 10 слайды — presentation.md](docs/presentation.md)
- [ERD диаграммасы — erd.md](docs/erd.md)
- [Іске қосу нұсқаулығы — START_HERE.txt](docs/START_HERE.txt)

Word есебі (`.docx`), PowerPoint презентациясы (`.pptx`) және графикалық ERD суреті толық ZIP жинағында да бар: [ZIP архивті осы чаттан жүктеу](sandbox:/mnt/data/CASE11_Warehouse_Management_Kopzhasar_Edil.zip).

## Деректер қорының моделі
15 негізгі кесте: `warehouses`, `warehouse_locations`, `categories`, `suppliers`, `products`, `employees`, `warehouse_stock`, `stock_movements`, `purchase_orders`, `purchase_order_items`, `goods_receipts`, `goods_receipt_items`, `stock_transfers`, `stock_transfer_items`, `inventory_checks`.

PK/FK байланыстары және UNIQUE, NOT NULL, DEFAULT, CHECK шектеулері деректер тұтастығын сақтауға арналған. Тест жазбалары синтетикалық және оқу мақсатына арналған.
