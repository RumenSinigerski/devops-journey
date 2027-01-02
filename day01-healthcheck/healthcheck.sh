#!/bin/bash

set -e -u -o pipefail

################################################
#Hostname
echo "Printing Hostname"
################################################
hostname
################################################
#Uptime
echo "Printing Uptime"
################################################
uptime
################################################
#Date
echo "Printing Date"
################################################
date
################################################
#CPU Load Avg
echo "Printing CPU Load Avg"
################################################
cat /proc/loadavg
################################################
#Free Memory
echo "Printing Free Memory"
################################################
free | grep Mem | awk '{print $3/$2 * 100.0}'
################################################
#Disk Usage
echo "Printing Disk Usage"
################################################
df -h
################################################
#Top 5 Proc.
echo "Printing Top 5 Proc."
################################################
ps aux | sort -nrk 3,3 | head -n 5
################################################
#Is the Service is running
echo "Printing Service Status"
################################################
check_service() {
  local svc="$1"
  if systemctl is-active --quiet "$svc"; then
    echo "[OK]   $svc is running"
    return 0
  else
    echo "[FAIL] $svc is not running"
    return 1
  fi
}

failed=0
for svc in "$@"; do
  check_service "$svc" || failed=1
done
exit "$failed"