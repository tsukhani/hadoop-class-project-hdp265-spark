# Hadoop Class Project — HDP 2.6.5 + Spark Edition

This pack adapts the original project to **Hortonworks Data Platform (HDP) 2.6.5** and swaps **Pig** for **Spark 2**.
Students will:
1) Use Ambari or CLI to bring up HDFS, YARN, Hive, Flume, Sqoop, and Spark2 clients.
2) Ingest synthetic web logs via **Apache Flume** and RDBMS data via **Sqoop**.
3) Run **Spark (PySpark)** jobs for log analytics and Spark SQL over Hive tables.
4) Create **Hive** external tables and run SQL queries (Hive-on-Tez).
5) Configure **YARN Capacity Scheduler** queues (HDP default) and schedule a daily pipeline script.
6) Practice monitoring and basic troubleshooting via Ambari + service UIs.

> Assumes HDP 2.6.5 sandbox/cluster with Spark2. Use `spark2-submit` and `pyspark2` where relevant.
> Typical client paths on HDP: `/usr/hdp/current/spark2-client`, `/usr/hdp/current/hive-client`, `/usr/hdp/current/flume-server`.

---

## Quickstart (cluster-level outline)

1. **Services**: Using Ambari, ensure **HDFS, YARN, Hive, Spark2, Flume, Sqoop, MySQL** (external) are installed/started.
2. **HDFS base dirs**:
   ```bash
   hdfs dfs -mkdir -p /data/logs/raw /data/retail /user/hadoop/output
   hdfs dfs -chmod -R 755 /data
   ```
3. **Generate logs**: `python3 data_generators/generate_web_logs.py --lines 500000 --out /tmp/logs`
4. **Flume**: `flume-ng agent -n agent -f flume/flume.conf` (HDFS sink → `/data/logs/raw/%Y/%m/%d/%H/`).
5. **MySQL + Sqoop**: `mysql -u root -p < sqoop/mysql_setup.sql` then `bash sqoop/sqoop_import.sh` (→ `/data/retail/orders_raw`).
6. **Hive tables**: `hive -f hive/create_log_table.hql` then `hive -f hive/sample_queries.hql`.
7. **Spark analytics**:
   - Batch: `bash spark/run_spark_jobs.sh`
   - Or ad‑hoc: `spark2-submit spark/top_urls_pyspark.py --input /data/logs/raw --output /user/hadoop/output/spark_top_urls`
8. **Resource mgmt**: Use **Capacity Scheduler** queues (`production`, `research`). Apply `scheduler/capacity-scheduler.xml` (or configure via Ambari).
9. **Schedule daily pipeline**: `crontab -e` ➜ `0 2 * * * /path/to/scripts/submit_daily_pipeline.sh`

See `rubric/rubric.md` for grading and `monitoring/checklist.md` for verification steps.
