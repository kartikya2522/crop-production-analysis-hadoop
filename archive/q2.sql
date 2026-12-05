USE crops;

WITH p AS (
    SELECT area, item, year, value AS prod
    FROM crops_part
    WHERE element = 'Production'
),
a AS (
    SELECT area, item, year, value AS ha
    FROM crops_part
    WHERE element = 'Area harvested'
),
pa AS (
    SELECT p.area, p.item, p.year, p.prod, a.ha
    FROM p
    JOIN a
      ON p.area = a.area
     AND p.item = a.item
     AND p.year = a.year
    WHERE a.ha > 0
)
SELECT year,
       item,
       SUM(CASE WHEN area = 'India' THEN prod END) /
       SUM(CASE WHEN area = 'India' THEN ha END) AS india_t_per_ha,
       SUM(prod) / SUM(ha) AS world_t_per_ha
FROM pa
WHERE item IN ('Rice', 'Wheat', 'Maize (corn)')
GROUP BY year, item
ORDER BY item, year;
