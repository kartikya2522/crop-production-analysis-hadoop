USE crops;
-- Q5: correlation between yield and area harvested, per crop
WITH p AS (SELECT area, item, year, value AS prod FROM crops_v WHERE element = 'Production'),
     a AS (SELECT area, item, year, value AS ha FROM crops_v WHERE element = 'Area harvested'),
     pa AS (SELECT p.area, p.item, p.year, p.prod, a.ha FROM p JOIN a
            ON p.area = a.area AND p.item = a.item AND p.year = a.year
            WHERE a.ha > 0 AND p.prod > 0)
SELECT item, corr(prod / ha, ha) AS corr_yield_area, COUNT(*) AS n
FROM pa WHERE item IN ('Rice', 'Wheat', 'Maize (corn)') GROUP BY item;
