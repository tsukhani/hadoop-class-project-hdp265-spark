CREATE DATABASE IF NOT EXISTS weblogs;
USE weblogs;

CREATE EXTERNAL TABLE IF NOT EXISTS logs_raw (
  ip STRING,
  ts STRING,
  method STRING,
  url STRING,
  status INT,
  bytes STRING,
  referrer STRING,
  useragent STRING
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.RegexSerDe'
WITH SERDEPROPERTIES (
  "input.regex" = "^(\\S+) \\S+ \\S+ \\[([^\\]]+)\\] \\\"(\\S+) (\\S+)[^\\\"]*\\\" (\\d{3}) (\\S+) \\\"([^\\\"]*)\\\" \\\"([^\\\"]*)\\\"$"
)
STORED AS TEXTFILE
LOCATION '/data/logs/raw';

CREATE TABLE IF NOT EXISTS logs_cleaned
STORED AS ORC AS
SELECT
  ip,
  from_unixtime(unix_timestamp(ts,'dd/MMM/yyyy:HH:mm:ss Z')) AS ts_parsed,
  substring(ts, 1, 12) as ts_ymd_h,
  method, url, status,
  CASE WHEN bytes='-' THEN 0 ELSE CAST(bytes AS BIGINT) END AS bytes,
  referrer, useragent
FROM logs_raw
WHERE status BETWEEN 200 AND 399;
