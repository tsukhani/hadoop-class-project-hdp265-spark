USE weblogs;

-- Top URLs
SELECT url, COUNT(*) AS hits
FROM logs_cleaned
GROUP BY url
ORDER BY hits DESC
LIMIT 20;

-- Hourly traffic
SELECT ts_ymd_h, COUNT(*) AS hits
FROM logs_cleaned
GROUP BY ts_ymd_h
ORDER BY ts_ymd_h;

-- Bytes served by URL
SELECT url, SUM(bytes) AS total_bytes
FROM logs_cleaned
GROUP BY url
ORDER BY total_bytes DESC
LIMIT 20;
