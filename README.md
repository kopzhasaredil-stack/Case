# CASE 11 - Warehouse Management System

**Орындаған:** Копжасар Еділ | **Тексерген:** Зұпар А.М | **Тобы:** 26 Lab | **Пән:** SQL

## Project structure

```text
Case/
├── README.md
├── docs/
│   ├── project_brief.md
│   ├── database_documentation.md
│   ├── erd_source.md
│   ├── final_report.md
│   └── presentation.md
├── database/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   └── 03_constraints.sql
├── queries/
│   ├── 01_basic_queries.sql
│   ├── 02_filtering.sql
│   ├── 03_aggregation.sql
│   ├── 04_joins.sql
│   ├── 05_case_update_delete.sql
│   └── 06_business_analysis.sql
├── results/
│   ├── query_results/
│   └── analysis_summary.md
└── presentation/
    ├── final_presentation.md
    └── README.md
```

## Project overview

CASE 11 designs a MySQL relational database for a distributor's central and regional warehouses. The model covers warehouse locations, categories, suppliers, products, employees, stock balances and movements, purchase orders, goods receipts, transfers and inventory reconciliation. It includes 15 core tables, synthetic sample data, SQL analytics, an ERD source, report and presentation content, and CSV KPI extracts.

## Run sequence

1. database/01_create_tables.sql
2. database/03_constraints.sql
3. database/02_insert_data.sql
4. Run the six query scripts in queries/.

Target DBMS: MySQL 8.0+. The schema script drops and recreates the coursework tables; use a test schema only. The GitHub schema SQL includes the table integrity declarations. database/03_constraints.sql lists/validates the installed constraint metadata.

## Query coverage

Basic SELECT, filtering, aggregates, GROUP BY/HAVING, INNER/LEFT/RIGHT JOIN, UNION-based FULL OUTER JOIN equivalent, multi-table joins, CASE, safe DML/DDL examples, stock valuation, reorder alerts, deadstock, supplier scorecards, procurement and audit analysis.

## Documentation

- docs/project_brief.md - goals, scope and design decisions.
- docs/database_documentation.md - 15-table catalogue and relationships.
- docs/erd_source.md - editable ERD source; the ERD image is included in the complete deliverable ZIP.
- docs/final_report.md - report text; the final PDF is included in the complete deliverable ZIP.
- docs/presentation.md and presentation/final_presentation.md - 10-slide deck content; PDF/PPTX exports are included in the complete deliverable ZIP.
- results/analysis_summary.md and results/query_results/ - sample KPI outputs.

**Binary deliverables:** ERD PNG, final_report.pdf and final_presentation.pdf / editable PPTX are supplied inside the complete project archive linked in the ChatGPT handoff, because this connected GitHub publishing interface accepts UTF-8 text files but does not expose binary upload attachments.

Sample records are synthetic and are intended for educational use only.
