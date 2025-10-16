#!/bin/bash
# === Mini Backup Script (Bash Version) ===
# Klasörü arşivler, ada tarih ekler, backup dosyasını Documents klasörüne koyar ve log yazar.

# === Değişkenler ===
SOURCE_DIR="$HOME/Documents/testdata"
BACKUP_DIR="$HOME/Documents"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
ZIP_FILE="backup_$DATE.zip"
ZIP_PATH="$BACKUP_DIR/$ZIP_FILE"
LOG_FILE="$BACKUP_DIR/backup.log"

# === testdata klasörünü oluştur (yoksa) ===
mkdir -p "$SOURCE_DIR"

# === Test dosyası oluştur (ilk seferde) ===
if [ ! -f "$SOURCE_DIR/test.txt" ]; then
  echo "Bu bir test dosyasıdır." > "$SOURCE_DIR/test.txt"
fi

# === Klasörü zip yap ===
7z a -tzip -r "$ZIP_PATH" "$SOURCE_DIR" > /dev/null

# === Log dosyasına yaz ===
echo "[$(date)] Backup oluşturuldu: $ZIP_FILE" >> "$LOG_FILE"
