# 💾 Mini Backup Script (v1.2)

A lightweight **Bash automation script** that creates `.zip` backups of a source folder, removes old backups, and logs every operation with timestamps and error handling.

---

## 📋 Features
- Automatically compresses a specified folder into a `.zip` file  
- Names backups with date and time  
- Automatically deletes backups older than 7 days  
- Logs all activities to `backup.log`  
- Creates missing folders if necessary  
- Generates a sample file for testing  

---

## ⚙️ Configuration

| Variable | Description | Default |
|-----------|-------------|----------|
| `SOURCE_DIR` | Folder to back up | `$HOME/Documents/testdata` |
| `BACKUP_DIR` | Where backups are stored | `$HOME/Documents/backups` |
| `DAYS_OLD` | Age (in days) of backups to delete | `7` |
| `LOG_FILE` | Path to the log file | `$BACKUP_DIR/backup.log` |

---

## 🚀 Usage

Run the script manually:

```bash
./backup.sh
