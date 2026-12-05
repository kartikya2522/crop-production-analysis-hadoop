USE crops;
CREATE VIEW IF NOT EXISTS crops_v AS
SELECT area, item, year, unit, value, element FROM crops_part
WHERE area NOT IN ('China, mainland', 'China, Hong Kong SAR',
                   'China, Macao SAR', 'China, Taiwan Province of');
