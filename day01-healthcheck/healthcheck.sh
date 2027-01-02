#!/bin/bash

set -e -u -o pipefail
##########
echo "################################################"
#Hostname
echo "Printing Hostname"
echo "################################################"
hostname
echo "################################################"
#Uptime
echo "Printing Uptime"
echo "################################################"
uptime
echo "################################################"
#Date
echo "Printing Date"
echo "################################################"
date
echo "################################################"
#CPU Load Avg
echo "Printing CPU Load Avg"
echo "################################################"
cat /proc/loadavg
echo "################################################"
#Free Memory
echo "Printing Free Memory"
echo "################################################"
free | grep Mem | awk '{print $3/$2 * 100.0}'
echo "################################################"
echo "Printing Disk Usage"
echo "################################################"
df -h
echo "################################################"
#Top 5 Proc.
echo "Printing Top 5 Proc."
echo "################################################"
ps aux | sort -nrk 3,3 | head -n 5
echo "################################################"
#Is the Service is running
echo "Printing Service Status"
echo "################################################"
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