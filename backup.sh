#!/bin/bash
# Automated backup script

SOURCE="/etc/nginx"
BACKUP_DIR="/var/backups/devops"
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
BACKUP_FILE="$BACKUP_DIR/nginx_config_$TIMESTAMP.tar.gz"
LOGFILE="/var/log/backup.log"

# Create backup directory if it doesn't exist
sudo mkdir -p $BACKUP_DIR

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Starting backup of $SOURCE..." | sudo tee -a $LOGFILE

# Create compressed backup
sudo tar -czf $BACKUP_FILE $SOURCE 2>/dev/null

if [ $? -eq 0 ]; then
    SIZE=$(sudo du -sh $BACKUP_FILE | awk '{print $1}')
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: Backup created at $BACKUP_FILE (Size: $SIZE)" | sudo tee -a $LOGFILE
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED: Backup failed!" | sudo tee -a $LOGFILE
fi

# Keep only last 7 backups
sudo find $BACKUP_DIR -name "*.tar.gz" -mtime +7 -delete
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Cleanup done. Current backups:" | sudo tee -a $LOGFILE
sudo ls -lh $BACKUP_DIR | sudo tee -a $LOGFILE
