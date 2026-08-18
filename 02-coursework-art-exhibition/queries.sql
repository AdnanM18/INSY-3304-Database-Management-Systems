-- Display paintings with painter and gallery
SELECT
    p.painting_id,
    p.title,
    pa.name AS painter_name,
    g.name AS gallery_name,
    g.location
FROM painting p
JOIN painter pa ON p.painter_id = pa.painter_id
JOIN gallery g ON p.gallery_id = g.gallery_id
ORDER BY p.title;

-- Count paintings by painter
SELECT
    pa.name,
    COUNT(p.painting_id) AS painting_count
FROM painter pa
LEFT JOIN painting p ON pa.painter_id = p.painter_id
GROUP BY pa.painter_id, pa.name
ORDER BY painting_count DESC;

-- Count paintings exhibited by gallery
SELECT
    g.name,
    COUNT(p.painting_id) AS exhibited_paintings
FROM gallery g
LEFT JOIN painting p ON g.gallery_id = p.gallery_id
GROUP BY g.gallery_id, g.name;
