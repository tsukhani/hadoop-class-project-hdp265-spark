#!/usr/bin/env bash
set -euo pipefail

echo "[1/3] Hive materialization"
hive -f hive/create_log_table.hql

echo "[2/3] Hive reporting queries"
hive -f hive/sample_queries.hql

echo "[3/3] Spark analytics batch"
bash spark/run_spark_jobs.sh
