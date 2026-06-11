#!/bin/bash
THRESHOLD=80
DISK_USAGE=$(df -h / | tail -1 | awk '{print $5}' | tr -d '%')
HOSTNAME=$(hostname)

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Checking disk on $HOSTNAME..."
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Current usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -gt "$THRESHOLD" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] WARNING: Disk above $THRESHOLD%!"
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] OK: Disk within safe limits."
fi
