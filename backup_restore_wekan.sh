#!/bin/bash

# requires root
if [ "$(id -u)" -ne 0 ]; then
    echo "Error: this script must be run as root (use sudo)"
    exit 1
fi

# get the current script's directory
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# find the most recent backups
LATEST_BACKUP=$(ls -td "$SCRIPT_DIR/backups/"*/ | head -n 1)

if [ -z "$LATEST_BACKUP" ]; then
    echo "No backups found in $SCRIPT_DIR/backups/"
    exit 1
fi

echo "Restoring from: $LATEST_BACKUP"

# bring down the docker compose if it is running
docker compose down

# find the mount points to copy the backups to (we will overwrite)
FOLDER1=$(docker volume inspect wekan_ferretdb-data --format '{{.Mountpoint}}')
FOLDER2=$(docker volume inspect wekan_wekan-files --format '{{.Mountpoint}}')

# perform the restore
cp -a "$LATEST_BACKUP/ferretdb-data/"* "$FOLDER1"/
cp -a "$LATEST_BACKUP/wekan-files/"* "$FOLDER2"/

# restart the services
docker compose up -d

echo "Restore complete from: $LATEST_BACKUP"
