INSERT INTO users (user_id, full_name, department, email) VALUES
(1, 'Jamie Carter', 'Finance', 'jamie.carter@example.com'),
(2, 'Chris Morgan', 'Operations', 'chris.morgan@example.com'),
(3, 'Dana Smith', 'Human Resources', 'dana.smith@example.com'),
(4, 'Robin Diaz', 'Sales', 'robin.diaz@example.com');

INSERT INTO technicians (technician_id, full_name, support_level) VALUES
(1, 'Sam Patel', 'Tier 1'),
(2, 'Jordan Kim', 'Tier 1'),
(3, 'Taylor Nguyen', 'Tier 2');

INSERT INTO tickets (
    ticket_id, user_id, technician_id, category, priority, status,
    issue_summary, created_at, resolved_at
) VALUES
(1001, 1, 1, 'Login', 'High', 'Resolved', 'Unable to sign into Windows account', '2026-08-01 08:15', '2026-08-01 09:05'),
(1002, 2, 2, 'Hardware', 'Medium', 'Open', 'Scanner not connecting to workstation', '2026-08-02 10:30', NULL),
(1003, 3, 3, 'Network', 'High', 'In Progress', 'Intermittent Wi-Fi connection', '2026-08-03 13:10', NULL),
(1004, 4, 1, 'Software', 'Low', 'Resolved', 'Microsoft Office add-in error', '2026-08-04 14:20', '2026-08-04 15:45'),
(1005, 2, 2, 'Password', 'Medium', 'Resolved', 'Password reset request', '2026-08-05 07:50', '2026-08-05 08:05'),
(1006, 1, NULL, 'Hardware', 'High', 'Open', 'Laptop will not power on', '2026-08-06 09:40', NULL);
