#!/bin/bash
# Service auto-restart monitor

SERVICE="nginx"
LOGFILE="/var/log/service-monitor.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo "[$TIMESTAMP] Checking $SERVICE status..." | sudo tee -a $LOGFILE

if systemctl is-active --quiet $SERVICE; then
    echo "[$TIMESTAMP] OK: $SERVICE is running." | sudo tee -a $LOGFILE
else
    echo "[$TIMESTAMP] WARNING: $SERVICE is down. Restarting..." | sudo tee -a $LOGFILE
    sudo systemctl restart $SERVICE
    
    if systemctl is-active --quiet $SERVICE; then
        echo "[$TIMESTAMP] OK: $SERVICE restarted successfully." | sudo tee -a $LOGFILE
    else
        echo "[$TIMESTAMP] CRITICAL: $SERVICE failed to restart!" | sudo tee -a $LOGFILE
    fi
fi
