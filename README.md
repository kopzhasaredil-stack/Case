# CASE 11 — Warehouse Management System

**Орындаған:** Копжасар Еділ  
**Тексерген:** Зұпар А.М  
**Тобы:** 26 Lab  
**Пән:** SQL

## Жоба мақсаты
Дистрибьюторлық компанияның қоймаларындағы тауар қорын, жеткізушілерден сатып алуды, тауар қабылдауды, қоймалар арасындағы ауыстыруды және түгендеуді басқару.

## Технология
- MySQL 8.0+
- Реляциялық деректер қоры, PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK
- JOIN, GROUP BY, HAVING, CASE және агрегаттық функциялар

## Негізгі кестелер
warehouses, warehouse_locations, categories, suppliers, products, employees, warehouse_stock, stock_movements, purchase_orders, purchase_order_items, goods_receipts, goods_receipt_items, stock_transfers, stock_transfer_items, inventory_checks.

## Жұмыс реті
1. MySQL Workbench ашыңыз.
2. 01_schema.sql файлын орындаңыз.
3. 02_seed_data.sql файлын орындаңыз.
4. 03_analytics_queries.sql сұраныстарын орындаңыз.
5. 04_demo_dml.sql файлын демонстрация үшін бөлек орындаңыз.

Толық есеп, презентация және ERD сызбасы дайын ZIP жинағында бар: [CASE11_Warehouse_Management_Kopzhasar_Edil.zip](https://github.com/kopzhasaredil-stack/Case/archive/refs/heads/main.zip) — архивті осы чаттан да жүктеуге болады.

## KPI
- Қоймадағы тауарлардың жалпы құны
- Қозғалыссыз қалған тауарлар (deadstock)
- Жеткізушілер рейтингі
- Қайта тапсырыс беру шегі төмен тауарлар
- Қоймалардағы қор құрылымы

> Оқу мақсатындағы синтетикалық деректер. Өндірістік жүйеде қолдануға арналмаған.
