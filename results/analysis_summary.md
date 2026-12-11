# CASE 11 - Warehouse Analysis Summary

These KPI values are calculated from the seeded warehouse_stock snapshot and product reference costs; they are not live operational metrics.

| KPI | Result |
|---|---:|
| Warehouses represented | 3 |
| Products represented in stock | 10 |
| Stock-position rows | 12 |
| Physical units | 290 |
| Reserved units | 15 |
| Available units | 275 |
| Inventory value | KZT 22,002,500 |
| Reorder alert positions | 5 |

## Inventory value by warehouse
| Warehouse | Physical units | Reserved | Value |
|---|---:|---:|---:|
| Almaty Central | 208 | 11 | KZT 16,606,500 |
| Astana Regional | 54 | 3 | KZT 4,599,000 |
| Shymkent Regional | 28 | 1 | KZT 797,000 |

## Interpretation
- Almaty Central holds the largest share of stock value and merits priority in cycle-count planning.
- Five warehouse/product positions are at or below reorder thresholds when reserved units are excluded.
- The seeded inventory checks contain two one-unit shortages: Laptop Pro 14 at Almaty Central and Office chair at Astana Regional.
- Procurement status in the sample is two Received, one Partial and one Sent.
- Before creating a new purchase order, planners should check transferable excess inventory at other warehouses.
