#!/bin/bash
# Smart Log Cleaner Tool

# Configuration
LOG_DIR="/var/log"
LOG_BACKUP_DIR="$HOME/log_backups"
LOG_FILE="$HOME/log_cleaner.log"
FILE_PATTERN="*.log"
CLEAN_OLDER_THAN_DAYS=7  # Only clean logs older than X days (set 0 to clean all)

# Ensure backup directory exists
mkdir -p "$LOG_BACKUP_DIR"

# Logging function
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log_message "Starting log cleanup in $LOG_DIR"

# Find log files to clean
find "$LOG_DIR" -type f -name "$FILE_PATTERN" | while read -r file; do
    # Skip files that are too new if CLEAN_OLDER_THAN_DAYS > 0
    if [ $CLEAN_OLDER_THAN_DAYS -gt 0 ] && [ $(find "$file" -mtime -$CLEAN_OLDER_THAN_DAYS | wc -l) -gt 0 ]; then
        log_message "Skipping $file (newer than $CLEAN_OLDER_THAN_DAYS days)"
        continue
    fi

    # Backup before cleaning
    cp "$file" "$LOG_BACKUP_DIR/$(basename $file)_$(date +%F_%H-%M-%S).bak"
    if [ $? -eq 0 ]; then
        log_message "Backup created for $file"
    else
        log_message "ERROR: Could not backup $file"
    fi

    # Clean the log
    truncate -s 0 "$file"
    if [ $? -eq 0 ]; then
        log_message "Cleaned $file"
    else
        log_message "ERROR: Could not clean $file"
    fi
done

log_message "Log cleanup finished."