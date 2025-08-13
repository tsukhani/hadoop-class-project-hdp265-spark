# Monitoring & Troubleshooting (HDP 2.6.5)

- Ambari dashboards: Service health, quick links to UIs
- NameNode UI: http://nn1:50070/ or 9870 depending on config
- ResourceManager UI: http://nn1:8088/
- Spark History Server (if enabled): check completed apps
- HDFS Health:
  - `hdfs dfsadmin -report`
  - `hdfs fsck / -files -blocks -locations`
- Logs:
  - `/var/log/hadoop/*`, `/var/log/spark2/*`, and app logs via YARN
- Common fixes:
  - Service start order via Ambari (HDFS first)
  - YARN queue misconfig → verify Capacity Scheduler
  - Time sync (NTP), hostname resolution
