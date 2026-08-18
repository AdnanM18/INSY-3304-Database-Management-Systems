# Store & Employee Relationship

A relational model based on database coursework.

## Business Rules
- Each store employs one or more employees.
- Each employee is employed by only one store.
- Each store has a unique ID, name, and location.
- Each employee has a unique ID, name, and store reference.

## Relationship
**Store 1 → Many Employees**

`employees.store_id` is a foreign key referencing `stores.id`.

## Files
- `schema.sql` – table definitions
- `seed.sql` – sample data
- `queries.sql` – example reporting queries
