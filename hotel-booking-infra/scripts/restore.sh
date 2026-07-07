#!/bin/bash

BACKUP=$1

docker exec -i hotel-db psql -U admin hoteldb < $BACKUP

echo "Restore Complete"