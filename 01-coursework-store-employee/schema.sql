PRAGMA foreign_keys = ON;

CREATE TABLE stores (
    id TEXT PRIMARY KEY,
    store_name TEXT NOT NULL,
    location TEXT NOT NULL
);

CREATE TABLE employees (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    store_id TEXT NOT NULL,
    FOREIGN KEY (store_id) REFERENCES stores(id)
);
