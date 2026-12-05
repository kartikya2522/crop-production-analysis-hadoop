CREATE DATABASE IF NOT EXISTS crops;

USE crops;

-- 1. EXTERNAL table over the raw CSV (all strings)

CREATE EXTERNAL TABLE IF NOT EXISTS crops_raw (
 area_code STRING,
 m49 STRING,
 area STRING,
 item_code STRING,
 cpc STRING,
 item STRING,
 element_code STRING,
 element STRING,
 year_code STRING,
 year STRING,
 unit STRING,
 value STRING,
 flag STRING,
 note STRING
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
STORED AS TEXTFILE
LOCATION '/crops/raw_dir'
TBLPROPERTIES ('skip.header.line.count'='1');

-- same thing over the sample (for the scale test)

CREATE EXTERNAL TABLE IF NOT EXISTS crops_raw_sample
LIKE crops_raw
LOCATION '/crops/sample';

-- 2. MANAGED Parquet table, countries only, typed columns

CREATE TABLE IF NOT EXISTS crops_clean
STORED AS PARQUET
AS
SELECT
 area,
 item,
 element,
 CAST(year AS INT) AS year,
 unit,
 CAST(value AS DOUBLE) AS value
FROM crops_raw
WHERE CAST(area_code AS INT) < 5000
  AND value != '';

-- 3. PARTITIONED (by element) ORC table

SET hive.exec.dynamic.partition=true;
SET hive.exec.dynamic.partition.mode=nonstrict;

CREATE TABLE IF NOT EXISTS crops_part (
 area STRING,
 item STRING,
 year INT,
 unit STRING,
 value DOUBLE
)
PARTITIONED BY (element STRING)
STORED AS ORC;

INSERT OVERWRITE TABLE crops_part
PARTITION (element)
SELECT
 area,
 item,
 year,
 unit,
 value,
 element
FROM crops_clean
WHERE element IN (
 'Production',
 'Yield',
 'Area harvested'
);

SHOW PARTITIONS crops_part;
