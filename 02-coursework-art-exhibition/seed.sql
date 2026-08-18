INSERT INTO painter (painter_id, name, birthdate) VALUES
(1, 'Avery Stone', '1980-04-15'),
(2, 'Riley Brooks', '1975-09-02'),
(3, 'Jordan Miles', '1990-01-23');

INSERT INTO gallery (gallery_id, name, location) VALUES
(1, 'Modern Arts Gallery', 'Fort Worth, TX'),
(2, 'City Arts Center', 'Dallas, TX');

INSERT INTO painting (painting_id, painter_id, title, creation_date, gallery_id) VALUES
(101, 1, 'Blue Horizon', '2021-06-10', 1),
(102, 1, 'Quiet City', '2022-02-18', 2),
(103, 2, 'Autumn Path', '2020-10-05', 1),
(104, 3, 'Night Lights', '2023-08-20', 2);
