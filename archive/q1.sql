USE crops;

SELECT item, area, value, rn
FROM (
  SELECT item,
         area,
         value,
         ROW_NUMBER() OVER (PARTITION BY item ORDER BY value DESC) AS rn
  FROM crops_part
  WHERE element = 'Production'
    AND item IN ('Rice', 'Wheat', 'Maize (corn)')
    AND year = (
      SELECT MAX(year)
      FROM crops_part
      WHERE element = 'Production'
    )
) t
WHERE rn <= 10
ORDER BY item, rn;
