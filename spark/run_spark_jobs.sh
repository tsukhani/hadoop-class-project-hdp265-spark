#!/usr/bin/env bash
set -euo pipefail

INPUT=${INPUT:-/data/logs/raw}
OUT_TOP=${OUT_TOP:-/user/hadoop/output/spark_top_urls_$(date +%s)}
OUT_SQL=${OUT_SQL:-/user/hadoop/output/spark_hourly_$(date +%s)}

echo "[Spark] Top URLs (RDD API)"
spark2-submit --master yarn --deploy-mode cluster   spark/top_urls_pyspark.py --input "${INPUT}" --output "${OUT_TOP}"

echo "[Spark SQL] Hourly traffic from Hive table"
spark2-submit --master yarn --deploy-mode cluster   spark/sql_hourly_traffic.py --output "${OUT_SQL}"

echo "Outputs:"
hdfs dfs -ls -R "${OUT_TOP}" | head
hdfs dfs -ls -R "${OUT_SQL}" | head
