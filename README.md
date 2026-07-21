# SQL Inventory Query Set

Production-ready SQL queries for inventory management and performance analytics using JOINs and GROUP BY operations.

## Queries Included

### 1. Inventory Status by Location
Multi-table JOIN analysis with location grouping
```sql
SELECT location_id, COUNT(*) as item_count, SUM(quantity) as total_qty
FROM inventory i
JOIN locations l ON i.location_id = l.id
GROUP BY location_id
```

### 2. Stock Movement Performance
6-table JOIN with time-based aggregation
```sql
SELECT p.product_id, p.name, SUM(m.quantity) as movement_total
FROM products p
JOIN movements m ON p.id = m.product_id
JOIN locations l ON m.location_id = l.id
GROUP BY p.product_id, p.name
HAVING SUM(m.quantity) > 100
```

### 3. Low Stock Alerts
JOIN with conditional filtering
```sql
SELECT p.id, p.name, i.quantity, i.reorder_point
FROM products p
JOIN inventory i ON p.id = i.product_id
WHERE i.quantity < i.reorder_point
```

## Technologies
- SQL (compatible with PostgreSQL, MySQL, SQLServer)
- Indexes recommended for large datasets

## Author
Vitalie Turcanu
