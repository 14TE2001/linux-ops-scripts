#!/bin/bash
#system health check: disk, memory, load, top processes

echo "==== Health Check: $(date) ===="
echo "--- Disk usage ---"
df -h | grep -v tmpfs

echo "--- Memory ---"
free -h 

echo "--- Load average ---"
uptime

echo "--- Top 5 cpu processes ---"
ps aux --sort=-%cpu | head -6

usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [ "$usage" -gt 80 ]; then
  echo "WARNING: Disk usage is ${usage}%"
fi
