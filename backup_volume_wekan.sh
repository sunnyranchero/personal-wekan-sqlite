#!/bin/bash

# requires root
if [ "$(id -u)" -ne 0 ]; then
    echo "Error: this script must be run as root (use sudo)"
    exit 1
fi

# stop containers
docker compose down

# get the volume paths
FOLDER1=$(docker volume inspect wekan_ferretdb-data --format '{{.Mountpoint}}')
FOLDER2=$(docker volume inspect wekan_wekan-files --format '{{.Mountpoint}}')

# get current script's directory
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# echo "$SCRIPT_DIR"

# create the backup dir
BACKUP_DIR="$SCRIPT_DIR/backups/$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

# perform the backup
cp -a "$FOLDER1" "$BACKUP_DIR/ferretdb-data"
cp -a "$FOLDER2" "$BACKUP_DIR/wekan-files"

docker compose up -d

echo "Backup saved to: $BACKUP_DIR"
