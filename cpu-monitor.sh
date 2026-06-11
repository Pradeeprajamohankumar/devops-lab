#!/bin/bash
# CPU Usage Monitor

THRESHOLD=80
LOGFILE="/var/log/cpu-monitor.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'.' -f1)

echo "[$TIMESTAMP] CPU Usage: $CPU_USAGE%" | tee -a $LOGFILE

if [ "$CPU_USAGE" -gt "$THRESHOLD" ]; then
    echo "[$TIMESTAMP] WARNING: CPU above $THRESHOLD%!" | tee -a $LOGFILE
else
    echo "[$TIMESTAMP] OK: CPU within safe limits." | tee -a $LOGFILE
fi
