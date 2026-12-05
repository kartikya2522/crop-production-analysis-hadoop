USE crops;

WITH p AS (
    SELECT area, year, value AS prod
    FROM crops_part
    WHERE element = 'Production'
      AND item = 'Rice'
),
a AS (
    SELECT area, year, value AS ha
    FROM crops_part
    WHERE element = 'Area harvested'
      AND item = 'Rice'
)
SELECT p.area,
       a.ha,
       p.prod / a.ha AS yield_t_ha
FROM p
JOIN a
  ON p.area = a.area
 AND p.year = a.year
WHERE a.ha > 0
  AND p.prod > 0
  AND p.year = (
      SELECT MAX(year)
      FROM crops_part
      WHERE element = 'Production'
  );
