#!/bin/bash

set -e -u -o pipefail

sudo apt update

hostname

uptime

date

cat /proc/loadavg

free | grep Mem | awk '{print $3/$2 * 100.0}'

df -h

ps aux | sort -nrk 3,3 | head -n 5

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