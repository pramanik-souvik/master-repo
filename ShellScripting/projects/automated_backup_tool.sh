#!/bin/bash
# Automated Backup Tool - Enhanced Version

# Configurable directories
SRC_DIR="$HOME/Documents"
DEST_DIR="$HOME/Backups"
LOG_FILE="$DEST_DIR/backup.log"
RETENTION_DAYS=7  # Delete backups older than this

# Ensure destination directory exists
mkdir -p "$DEST_DIR"

# Generate backup filename with timestamp
BACKUP_FILE="$DEST_DIR/backup_$(date +%F_%H-%M-%S).tar.gz"

# Function to log messages
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# Check if source directory exists
if [ ! -d "$SRC_DIR" ]; then
    log_message "ERROR: Source directory '$SRC_DIR' does not exist."
    exit 1
fi

# Perform the backup
tar -czf "$BACKUP_FILE" -C "$SRC_DIR" .
if [ $? -eq 0 ]; then
    log_message "Backup completed successfully: $BACKUP_FILE"
else
    log_message "ERROR: Backup failed."
    exit 1
fi

# Clean up old backups
find "$DEST_DIR" -name "backup_*.tar.gz" -type f -mtime +$RETENTION_DAYS -exec rm -f {} \;
log_message "Old backups older than $RETENTION_DAYS days have been removed."

log_message "Backup process finished."