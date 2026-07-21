-- SQL Inventory Management Query Set

-- Query 1: Inventory Status by Location with Stock Levels
SELECT 
    l.location_id,
    l.location_name,
    COUNT(i.item_id) as total_items,
    SUM(i.quantity) as total_quantity,
    AVG(i.quantity) as avg_quantity_per_item,
    MIN(i.quantity) as min_stock,
    MAX(i.quantity) as max_stock
FROM inventory i
JOIN locations l ON i.location_id = l.id
GROUP BY l.location_id, l.location_name
ORDER BY total_quantity DESC;

-- Query 2: Low Stock Alert - 6 Table JOIN
SELECT 
    p.product_id,
    p.product_name,
    i.quantity as current_stock,
    i.reorder_point,
    l.location_name,
    (i.reorder_point - i.quantity) as units_needed,
    m.last_movement_date
FROM products p
JOIN inventory i ON p.id = i.product_id
JOIN locations l ON i.location_id = l.id
JOIN movements m ON p.id = m.product_id AND i.location_id = m.location_id
JOIN suppliers s ON p.supplier_id = s.id
JOIN categories c ON p.category_id = c.id
WHERE i.quantity < i.reorder_point
GROUP BY p.product_id, p.product_name, i.quantity, i.reorder_point, l.location_name, m.last_movement_date
HAVING COUNT(*) >= 1
ORDER BY units_needed DESC;

-- Query 3: Movement Performance by Product Category
SELECT 
    c.category_name,
    p.product_name,
    SUM(m.quantity) as total_movement,
    COUNT(m.movement_id) as movement_count,
    AVG(m.quantity) as avg_quantity_per_movement,
    MAX(m.movement_date) as last_movement
FROM movements m
JOIN products p ON m.product_id = p.id
JOIN categories c ON p.category_id = c.id
GROUP BY c.category_name, p.product_name
HAVING SUM(m.quantity) > 100
ORDER BY category_name, total_movement DESC;

-- Query 4: Inventory Turnover Ratio
SELECT 
    l.location_name,
    DATE_TRUNC('month', m.movement_date)::date as month,
    SUM(m.quantity) as monthly_movement,
    (SELECT SUM(quantity) FROM inventory WHERE location_id = l.id) as current_stock,
    ROUND((SUM(m.quantity)::numeric / NULLIF((SELECT SUM(quantity) FROM inventory WHERE location_id = l.id), 0)) * 100, 2) as turnover_rate
FROM movements m
JOIN locations l ON m.location_id = l.id
GROUP BY l.location_name, DATE_TRUNC('month', m.movement_date)
ORDER BY month DESC, turnover_rate DESC;
