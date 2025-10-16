#!/bin/bash
# === Mini Backup Script v1.2 ===
# Automates folder backup with logging, error handling, and cleanup of old backups.

SOURCE_DIR="$HOME/Documents/testdata"
BACKUP_DIR="$HOME/Documents/backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
ZIP_FILE="backup_$DATE.zip"
ZIP_PATH="$BACKUP_DIR/$ZIP_FILE"
LOG_FILE="$BACKUP_DIR/backup.log"

# --- Create directories if they don't exist ---
mkdir -p "$SOURCE_DIR" "$BACKUP_DIR"

# --- Create a sample file if the folder is empty (for testing) ---
if [ ! -f "$SOURCE_DIR/test.txt" ]; then
  echo "This is a test file." > "$SOURCE_DIR/test.txt"
fi

# --- Start backup process ---
echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO: Backup process started..." >> "$LOG_FILE"

if 7z a -tzip "$ZIP_PATH" "$SOURCE_DIR" > /dev/null 2>&1; then
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: Backup created → $ZIP_FILE" >> "$LOG_FILE"
else
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: Backup failed!" >> "$LOG_FILE"
  exit 1
fi

# --- Delete backups older than 7 days ---
find "$BACKUP_DIR" -name "backup_*.zip" -type f -mtime +7 -exec rm {} \;
echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO: Old backups cleaned up." >> "$LOG_FILE"

#test commit
