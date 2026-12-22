-- ============================================
-- India Villages API - SQL Queries
-- Author: Data Analyst
-- ============================================

-- 1. Get All States
SELECT id, name 
FROM state
ORDER BY name;

-- 2. Get Districts by State
SELECT id, name 
FROM district
WHERE state_id = 1
ORDER BY name;

-- 3. Get Sub-Districts by District
SELECT id, name 
FROM sub_district
WHERE district_id = 10
ORDER BY name;

-- 4. Get Villages by Sub-District
SELECT id, name 
FROM village
WHERE sub_district_id = 50
ORDER BY name
LIMIT 100;

-- 5. Search Village
SELECT v.name, sd.name, d.name, s.name
FROM village v
JOIN sub_district sd ON v.sub_district_id = sd.id
JOIN district d ON sd.district_id = d.id
JOIN state s ON d.state_id = s.id
WHERE v.name ILIKE 'luj%'
LIMIT 10;

-- 6. Full address format
SELECT 
    v.name AS village,
    sd.name AS sub_district,
    d.name AS district,
    s.name AS state,
    'India' AS country
FROM village v
JOIN sub_district sd ON v.sub_district_id = sd.id
JOIN district d ON sd.district_id = d.id
JOIN state s ON d.state_id = s.id
LIMIT 5;

-- 7. Optional cross check
SELECT COUNT(*) 
FROM village
WHERE sub_district_id = 50;

-- 8. Top States by Village Count
SELECT s.name AS state, COUNT(v.id) AS total_villages
FROM village v
JOIN sub_district sd ON v.sub_district_id = sd.id
JOIN district d ON sd.district_id = d.id
JOIN state s ON d.state_id = s.id
GROUP BY s.name
ORDER BY total_villages DESC;

-- 9. Districts with Highest Villages
SELECT d.name AS district, s.name AS state, COUNT(v.id) AS village_count
FROM village v
JOIN sub_district sd ON v.sub_district_id = sd.id
JOIN district d ON sd.district_id = d.id
JOIN state s ON d.state_id = s.id
GROUP BY d.name, s.name
ORDER BY village_count DESC
LIMIT 10;

-- 10. Average Villages per Sub-District
SELECT AVG(village_count) 
FROM (
    SELECT sd.id, COUNT(v.id) AS village_count
    FROM village v
    JOIN sub_district sd ON v.sub_district_id = sd.id
    GROUP BY sd.id
) t;

-- 11. Duplicate Village Names
SELECT v.name, COUNT(*) AS count
FROM village v
GROUP BY v.name
HAVING COUNT(*) > 1
ORDER BY count DESC
LIMIT 10;

-- 12. States with Missing / Small Data
SELECT s.name, COUNT(v.id) AS village_count
FROM village v
JOIN sub_district sd ON v.sub_district_id = sd.id
JOIN district d ON sd.district_id = d.id
JOIN state s ON d.state_id = s.id
GROUP BY s.name
ORDER BY village_count ASC;

-- 13. Performance Check
EXPLAIN ANALYZE
SELECT * FROM village
WHERE name ILIKE 'luj%';