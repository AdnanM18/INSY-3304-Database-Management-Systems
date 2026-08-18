-- Open and in-progress tickets
SELECT
    t.ticket_id,
    u.full_name AS requester,
    t.category,
    t.priority,
    t.status,
    COALESCE(tech.full_name, 'Unassigned') AS technician
FROM tickets t
JOIN users u ON t.user_id = u.user_id
LEFT JOIN technicians tech ON t.technician_id = tech.technician_id
WHERE t.status <> 'Resolved'
ORDER BY
    CASE t.priority
        WHEN 'High' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'Low' THEN 3
        ELSE 4
    END,
    t.created_at;

-- Ticket count by category
SELECT
    category,
    COUNT(*) AS ticket_count
FROM tickets
GROUP BY category
ORDER BY ticket_count DESC;

-- Technician workload
SELECT
    tech.full_name,
    COUNT(t.ticket_id) AS assigned_tickets,
    SUM(CASE WHEN t.status <> 'Resolved' THEN 1 ELSE 0 END) AS active_tickets
FROM technicians tech
LEFT JOIN tickets t ON tech.technician_id = t.technician_id
GROUP BY tech.technician_id, tech.full_name
ORDER BY active_tickets DESC;

-- Resolved tickets with approximate resolution time in hours (SQLite julianday)
SELECT
    ticket_id,
    issue_summary,
    ROUND((julianday(resolved_at) - julianday(created_at)) * 24, 2) AS resolution_hours
FROM tickets
WHERE resolved_at IS NOT NULL
ORDER BY resolution_hours DESC;
