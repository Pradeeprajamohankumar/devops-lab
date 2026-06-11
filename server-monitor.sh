#!/bin/bash
# Master Server Monitor
# Runs all checks and produces a single status report

LOGFILE="/var/log/server-monitor.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
HOSTNAME=$(hostname)

echo "========================================" | tee -a $LOGFILE
echo "[$TIMESTAMP] SERVER REPORT: $HOSTNAME" | tee -a $LOGFILE
echo "========================================" | tee -a $LOGFILE

# Disk Check
DISK=$(df -h / | tail -1 | awk '{print $5}')
echo "DISK USAGE: $DISK" | tee -a $LOGFILE

# Memory Check
MEM=$(free -h | grep Mem | awk '{print $3"/"$2}')
echo "MEMORY: $MEM" | tee -a $LOGFILE

# CPU Load
LOAD=$(uptime | awk -F'load average:' '{print $2}')
echo "LOAD AVERAGE:$LOAD" | tee -a $LOGFILE

# Service Checks
for SERVICE in nginx ssh cron; do
    if systemctl is-active --quiet $SERVICE; then
        echo "SERVICE $SERVICE: OK" | tee -a $LOGFILE
    else
        echo "SERVICE $SERVICE: DOWN" | tee -a $LOGFILE
    fi
done

echo "========================================" | tee -a $LOGFILE
