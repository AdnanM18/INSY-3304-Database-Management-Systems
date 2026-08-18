INSERT INTO employees (employee_id, full_name, department) VALUES
(1, 'Alex Johnson', 'Operations'),
(2, 'Morgan Ellis', 'Finance'),
(3, 'Casey Turner', 'IT'),
(4, 'Riley Adams', 'Sales');

INSERT INTO locations (location_id, location_name, city) VALUES
(1, 'Fort Worth Office', 'Fort Worth'),
(2, 'Dallas Office', 'Dallas');

INSERT INTO assets (
    asset_id, asset_tag, asset_type, manufacturer, model, serial_number,
    purchase_date, warranty_end, status, location_id
) VALUES
(1, 'LT-1001', 'Laptop', 'Dell', 'Latitude 5440', 'SN-D5440-001', '2024-01-15', '2027-01-15', 'Active', 1),
(2, 'LT-1002', 'Laptop', 'Lenovo', 'ThinkPad T14', 'SN-T14-002', '2023-03-20', '2026-03-20', 'In Repair', 1),
(3, 'DT-2001', 'Desktop', 'HP', 'EliteDesk 800', 'SN-HP800-003', '2022-07-11', '2025-07-11', 'Active', 2),
(4, 'MN-3001', 'Monitor', 'Dell', 'P2422H', 'SN-P2422H-004', '2024-05-08', '2027-05-08', 'Active', 1),
(5, 'LT-1003', 'Laptop', 'Dell', 'Latitude 5430', 'SN-D5430-005', '2022-02-01', '2025-02-01', 'Retired', 2);

INSERT INTO asset_assignments (
    assignment_id, asset_id, employee_id, assigned_date, returned_date
) VALUES
(1, 1, 1, '2024-01-20', NULL),
(2, 2, 2, '2023-03-25', NULL),
(3, 3, 4, '2022-07-15', NULL),
(4, 5, 3, '2022-02-10', '2025-02-05');
