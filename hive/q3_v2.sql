USE crops;

WITH w AS (
    SELECT item,
           year,
           SUM(value) AS v
    FROM crops_v
    WHERE element = 'Production'
      AND item IN (
          SELECT DISTINCT item
          FROM crops_v
          WHERE element = 'Area harvested'
      )
    GROUP BY item, year
),
mx AS (
    SELECT MAX(year) AS y
    FROM w
)
SELECT e.item,
       s.v AS start_prod,
       e.v AS end_prod,
       POWER(e.v / s.v, 1.0 / 20) - 1 AS cagr
FROM w e
JOIN mx
  ON e.year = mx.y
JOIN w s
  ON s.item = e.item
 AND s.year = mx.y - 20
WHERE s.v > 100000
  AND e.item NOT LIKE '%n.e.c.%'
  AND e.item NOT LIKE '%primary%'
  AND e.item NOT LIKE '%Total%'
ORDER BY cagr DESC
LIMIT 15;
