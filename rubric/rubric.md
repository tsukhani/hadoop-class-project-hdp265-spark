# Grading Rubric — HDP 2.6.5 + Spark (100 pts + 10 bonus)

**Cluster & Services (20 pts)**
- HDFS + YARN + Hive + Spark2 running; dirs created (10)
- Proper permissions/ownership; Ambari shows green (10)

**Data Ingestion (15 pts)**
- Flume spooling logs to time-based HDFS paths (10)
- Sqoop import for MySQL -> HDFS (5)

**Processing with Spark (25 pts)**
- RDD job (`top_urls_pyspark.py`) runs and writes results (15)
- Spark SQL job over Hive table produces hourly counts (10)

**Hive Analytics (15 pts)**
- External table + ORC CTAS created correctly (10)
- Sample queries run and produce expected results (5)

**YARN Scheduling (15 pts)**
- Capacity Scheduler queues configured (production/research) (10)
- Evidence of jobs landing in correct queues (5)

**Monitoring & Troubleshooting (10 pts)**
- Screenshots of Ambari/YARN UIs; short incident write-up (10)

**Report & README (5 pts)**
- Clear steps, commands, and architecture summary (5)

**Bonus (up to 10 pts)**
- Kerberos sandbox demo OR
- Basic Ranger policies OR
- Small Oozie/Airflow orchestration for Spark jobs
