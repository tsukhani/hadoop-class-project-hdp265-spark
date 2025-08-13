#!/usr/bin/env python2
from pyspark.sql import SparkSession
from pyspark.sql.functions import count

def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("--table", default="weblogs.logs_cleaned")
    ap.add_argument("--output", required=True, help="HDFS output dir for CSV")
    args = ap.parse_args()

    spark = SparkSession.builder.appName("HourlyTrafficSQL").enableHiveSupport().getOrCreate()
    df = spark.table(args.table)
    hourly = df.groupBy("ts_ymd_h").agg(count("*").alias("hits")).orderBy("ts_ymd_h")
    hourly.coalesce(1).write.mode("overwrite").option("header", "true").csv(args.output)
    hourly.show(20, truncate=False)
    spark.stop()

if __name__ == "__main__":
    main()
