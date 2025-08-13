#!/usr/bin/env python2
# Works with Spark2 on HDP 2.6.5 (Python 2 env often default). Compatible with Py3 as well.
import re, sys
from pyspark.sql import SparkSession
from pyspark.sql.functions import col

LOG_RE = re.compile(r'^(\S+) \S+ \S+ \[([^\]]+)\] "(\S+) (\S+)[^"]*" (\d{3}) (\S+) "([^"]*)" "([^"]*)"$')

def parse_line(line):
    m = LOG_RE.match(line)
    if not m:
        return None
    url = m.group(4)
    return (url, 1)

def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("--input", required=True, help="HDFS path like /data/logs/raw")
    ap.add_argument("--output", required=True, help="HDFS output dir")
    args = ap.parse_args()

    spark = SparkSession.builder.appName("TopURLs").enableHiveSupport().getOrCreate()
    sc = spark.sparkContext

    rdd = sc.textFile(args.input).map(parse_line).filter(lambda x: x is not None)
    counts = rdd.reduceByKey(lambda a,b: a+b)
    # Save full counts
    counts.map(lambda kv: "%s\t%d" % (kv[0], kv[1])).saveAsTextFile(args.output)

    # Show top 20 in driver logs
    top20 = counts.takeOrdered(20, key=lambda kv: -kv[1])
    for url, c in top20:
        sys.stdout.write("%s\t%d\n" % (url, c))

    spark.stop()

if __name__ == "__main__":
    main()
