-- Current asset assignments
SELECT
    a.asset_tag,
    a.asset_type,
    a.manufacturer,
    a.model,
    e.full_name AS assigned_to,
    e.department,
    l.location_name,
    a.status
FROM asset_assignments aa
JOIN assets a ON aa.asset_id = a.asset_id
JOIN employees e ON aa.employee_id = e.employee_id
JOIN locations l ON a.location_id = l.location_id
WHERE aa.returned_date IS NULL
ORDER BY e.full_name;

-- Inventory count by asset type and status
SELECT
    asset_type,
    status,
    COUNT(*) AS quantity
FROM assets
GROUP BY asset_type, status
ORDER BY asset_type, status;

-- Assets with expired warranties
SELECT
    asset_tag,
    asset_type,
    manufacturer,
    model,
    warranty_end,
    status
FROM assets
WHERE warranty_end < DATE('now')
ORDER BY warranty_end;

-- Assets not currently assigned
SELECT
    a.asset_tag,
    a.asset_type,
    a.status
FROM assets a
LEFT JOIN asset_assignments aa
    ON a.asset_id = aa.asset_id
    AND aa.returned_date IS NULL
WHERE aa.assignment_id IS NULL
ORDER BY a.asset_tag;
