# 🗃️ Daily System Backup Script (Bash)

This Bash script performs daily system backups with local retention, log rotation, and email alerting on failure via Postfix.

---

## 🔧 Features

- ✅ Backs up `/etc` (or any directory) daily
- ✅ Saves compressed `.tar.gz` backups in `/var/backups/system`
- ✅ Retains only the last 7 backups (configurable)
- ✅ Logs each run to `/var/log/backup/`, with log rotation
- ✅ Sends email alerts via Postfix if a backup fails
- ✅ Runs automatically via cron

---

## 🛠️ Setup Instructions

### 1. 🔒 Make the Script Executable

```bash
chmod +x daily_backup.sh
