#!/bin/bash

mkdir -p backups

TIMESTAMP=$(date +%F_%H-%M-%S)

docker exec hotel-db pg_dump -U admin hoteldb > backups/backup_$TIMESTAMP.sql

echo "Backup Created"