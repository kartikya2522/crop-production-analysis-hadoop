-- Usage: pig -x mapreduce -param INPUT=/crops/sample/sample.csv -param OUT=/crops/output/pig_sample crops.pig
--        pig -x mapreduce -param INPUT=/crops/raw/crops.csv     -param OUT=/crops/output/pig_full   crops.pig

REGISTER /home/karti/pig/lib/piggybank.jar;

DEFINE LOADER org.apache.pig.piggybank.storage.CSVExcelStorage(',', 'NO_MULTILINE', 'UNIX', 'SKIP_INPUT_HEADER');

raw = LOAD '$INPUT' USING LOADER AS
 (acode:int, m49:chararray, area:chararray,
  icode:chararray, cpc:chararray,
  item:chararray, ecode:chararray,
  element:chararray, ycode:chararray,
  year:int, unit:chararray,
  value:double, flag:chararray,
  note:chararray);

five = FILTER raw BY area IN
 ('India','China','United States of America',
  'Brazil','Russian Federation')
 AND element == 'Yield'
 AND value IS NOT NULL
 AND year IS NOT NULL;

-- average yield per crop per country
by_ci   = GROUP five BY (area, item);

avg_y   = FOREACH by_ci GENERATE
 FLATTEN(group) AS (area, item),
 AVG(five.value) AS avg_yield;

avg_ord = ORDER avg_y BY avg_yield DESC;

top50   = LIMIT avg_ord 50;

STORE avg_ord
 INTO '$OUT/avg_yield'
 USING PigStorage(',');

-- year-on-year growth by self-join on year+1

cur  = FOREACH five
 GENERATE area, item, year, value;

prev = FOREACH five
 GENERATE area AS a2,
          item AS i2,
          year + 1 AS year,
          value AS pv;

j = JOIN cur BY (area, item, year),
         prev BY (a2, i2, year);

yoy = FOREACH j GENERATE
 cur::area AS area,
 cur::item AS item,
 cur::year AS year,
 ((cur::value - prev::pv) / prev::pv) * 100.0 AS yoy_pct;

STORE yoy
 INTO '$OUT/yoy'
 USING PigStorage(',');

-- extra operators: DISTINCT, SPLIT, UNION, built-in functions

names = FOREACH five GENERATE item;

items = DISTINCT names;

STORE items
 INTO '$OUT/distinct_items'
 USING PigStorage(',');

SPLIT five INTO
 big IF value > 30000,
 small IF value <= 30000;

both = UNION big, small;

cnt = FOREACH (GROUP both ALL)
 GENERATE COUNT(both) AS rows_after_union;

STORE cnt
 INTO '$OUT/union_count'
 USING PigStorage(',');

rounded = FOREACH avg_y
 GENERATE area,
          UPPER(item) AS item,
          ROUND(avg_yield) AS avg_yield_rounded;

STORE rounded
 INTO '$OUT/rounded'
 USING PigStorage(',');
