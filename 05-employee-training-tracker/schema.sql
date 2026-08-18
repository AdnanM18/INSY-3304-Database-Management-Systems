PRAGMA foreign_keys = ON;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    department TEXT NOT NULL,
    hire_date TEXT NOT NULL
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    category TEXT NOT NULL,
    required_for_all INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE employee_training (
    training_id INTEGER PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    completion_date TEXT,
    expiration_date TEXT,
    status TEXT NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
