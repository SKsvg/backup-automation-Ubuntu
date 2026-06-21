# Backup Automation

## 📌 Overview
A shell script–based backup automation tool that:
- Creates compressed `.tar.gz` backups of project files.
- Stores backups locally and optionally copies them to external/cloud drives.
- Provides restore functionality with logging.

## 🗂 Project Structure
backup-automation/
├── backup.sh       # Script to create backups

├── restore.sh      # Script to restore backups

├── README.md       # Documentation

└── logs/           # Backup and restore logs

## ⚙️ Prerequisites
- Linux or WSL environment
- Bash shell
- `tar` and `gzip` installed
- Git (for version control and pushing backups to GitHub)

## 🚀 Usage

### 1. Run Backup
```bash
./backup.sh

Creates a backup in ~/backups

Copies backup to /mnt/d/backups (or your chosen destination)

Logs activity in ~/backup/backup.log
=========================================================================================================
./restore.sh
Lists available backups

Prompts for filename to restore

Restores files into your project directory

Logs activity in ~/restore.log

📒 Logs
Backup log: ~/backup/backup.log

Restore log: ~/restore.log

🛡️ Best Practices
Always verify restored files with ls after running restore.sh.

Keep .gitignore updated to avoid pushing sensitive files.

Use meaningful commit messages when uploading backups.

🤝 Contributing
Pull requests are welcome. For major changes, open an issue first to discuss what you’d like to change.

📜 License
MIT License 
