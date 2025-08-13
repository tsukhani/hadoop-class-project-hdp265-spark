#!/usr/bin/env bash
set -euo pipefail
MYSQL_HOST=${MYSQL_HOST:-localhost}
MYSQL_DB=${MYSQL_DB:-retail}
MYSQL_USER=${MYSQL_USER:-root}
MYSQL_PASS=${MYSQL_PASS:-root}
TARGET_DIR=${TARGET_DIR:-/data/retail/orders_raw}
MAPPERS=${MAPPERS:-2}

echo "Importing MySQL ${MYSQL_DB}.orders to HDFS ${TARGET_DIR} ..."
sqoop import   --connect jdbc:mysql://${MYSQL_HOST}:3306/${MYSQL_DB}   --username ${MYSQL_USER} --password ${MYSQL_PASS}   --table orders   --target-dir ${TARGET_DIR}   --as-textfile   --fields-terminated-by '\t'   --num-mappers ${MAPPERS}

hdfs dfs -ls -h ${TARGET_DIR} || true
