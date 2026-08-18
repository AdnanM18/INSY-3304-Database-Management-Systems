INSERT INTO employees (employee_id, full_name, department, hire_date) VALUES
(1, 'Jordan White', 'IT', '2024-01-10'),
(2, 'Cameron Lewis', 'Operations', '2023-06-12'),
(3, 'Avery King', 'Finance', '2025-02-03'),
(4, 'Parker Hall', 'Sales', '2022-11-18');

INSERT INTO courses (course_id, course_name, category, required_for_all) VALUES
(1, 'Security Awareness', 'Cybersecurity', 1),
(2, 'Workplace Safety', 'Compliance', 1),
(3, 'IT Support Fundamentals', 'Technical', 0),
(4, 'Data Privacy Basics', 'Compliance', 1);

INSERT INTO employee_training (
    training_id, employee_id, course_id, completion_date, expiration_date, status
) VALUES
(1, 1, 1, '2026-01-15', '2027-01-15', 'Completed'),
(2, 1, 3, '2026-03-10', NULL, 'Completed'),
(3, 2, 1, '2025-09-01', '2026-09-01', 'Completed'),
(4, 2, 2, NULL, NULL, 'Pending'),
(5, 3, 1, '2026-04-05', '2027-04-05', 'Completed'),
(6, 3, 4, '2026-04-06', '2027-04-06', 'Completed'),
(7, 4, 1, '2025-08-25', '2026-08-25', 'Completed'),
(8, 4, 2, '2025-08-25', '2026-08-25', 'Completed');
