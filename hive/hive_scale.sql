USE crops;

SELECT item,
       COUNT(*) AS n,
       COUNT(DISTINCT area) AS countries
FROM crops_raw
WHERE element = 'Production'
GROUP BY item
ORDER BY n DESC
LIMIT 10;
