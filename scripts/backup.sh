#!/bin/bash
BACKUP_DIR="$HOME/pihole-backups"
DATE=$(date +%Y-%m-%d_%H-%M)
mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/pihole-backup-$DATE.tar.gz" etc-pihole/
echo "Backup gespeichert: $BACKUP_DIR/pihole-backup-$DATE.tar.gz"
find "$BACKUP_DIR" -name "*.tar.gz" -mtime +30 -delete