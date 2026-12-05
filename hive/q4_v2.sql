USE crops;
-- Q4: highest rice yield, latest year (all countries)
SELECT area, value, unit FROM crops_v
WHERE element = 'Yield' AND item = 'Rice' AND year = 2024
ORDER BY value DESC LIMIT 10;
-- Q4: same, countries harvesting at least 50,000 ha
WITH y AS (SELECT area, value AS yield_kg_ha FROM crops_v
           WHERE element = 'Yield' AND item = 'Rice' AND year = 2024),
     a AS (SELECT area, value AS ha FROM crops_v
           WHERE element = 'Area harvested' AND item = 'Rice' AND year = 2024)
SELECT y.area, y.yield_kg_ha, a.ha FROM y JOIN a ON y.area = a.area
WHERE a.ha >= 50000 ORDER BY y.yield_kg_ha DESC LIMIT 10;
