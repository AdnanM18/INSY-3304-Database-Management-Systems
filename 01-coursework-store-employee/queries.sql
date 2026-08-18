-- Show each employee with their store
SELECT
    e.id AS employee_id,
    e.name AS employee_name,
    s.store_name,
    s.location
FROM employees e
JOIN stores s ON e.store_id = s.id
ORDER BY s.store_name, e.name;

-- Count employees per store
SELECT
    s.store_name,
    COUNT(e.id) AS employee_count
FROM stores s
LEFT JOIN employees e ON s.id = e.store_id
GROUP BY s.id, s.store_name
ORDER BY employee_count DESC;
