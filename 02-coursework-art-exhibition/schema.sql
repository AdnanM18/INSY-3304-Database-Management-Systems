PRAGMA foreign_keys = ON;

CREATE TABLE painter (
    painter_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    birthdate TEXT
);

CREATE TABLE gallery (
    gallery_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT NOT NULL
);

CREATE TABLE painting (
    painting_id INTEGER PRIMARY KEY,
    painter_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    creation_date TEXT,
    gallery_id INTEGER NOT NULL,
    FOREIGN KEY (painter_id) REFERENCES painter(painter_id),
    FOREIGN KEY (gallery_id) REFERENCES gallery(gallery_id)
);
