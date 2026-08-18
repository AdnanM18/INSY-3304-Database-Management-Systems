-- Pending training
SELECT
    e.full_name,
    e.department,
    c.course_name,
    et.status
FROM employee_training et
JOIN employees e ON et.employee_id = e.employee_id
JOIN courses c ON et.course_id = c.course_id
WHERE et.status <> 'Completed'
ORDER BY e.full_name;

-- Certifications/training expiring within 60 days
SELECT
    e.full_name,
    c.course_name,
    et.expiration_date
FROM employee_training et
JOIN employees e ON et.employee_id = e.employee_id
JOIN courses c ON et.course_id = c.course_id
WHERE et.expiration_date IS NOT NULL
  AND et.expiration_date BETWEEN DATE('now') AND DATE('now', '+60 days')
ORDER BY et.expiration_date;

-- Completion count by department
SELECT
    e.department,
    SUM(CASE WHEN et.status = 'Completed' THEN 1 ELSE 0 END) AS completed_records,
    COUNT(et.training_id) AS total_records
FROM employees e
LEFT JOIN employee_training et ON e.employee_id = et.employee_id
GROUP BY e.department
ORDER BY e.department;

-- Show all employee training history
SELECT
    e.full_name,
    c.course_name,
    c.category,
    et.status,
    et.completion_date,
    et.expiration_date
FROM employee_training et
JOIN employees e ON et.employee_id = e.employee_id
JOIN courses c ON et.course_id = c.course_id
ORDER BY e.full_name, c.course_name;
