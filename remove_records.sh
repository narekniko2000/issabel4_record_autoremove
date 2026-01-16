#!/bin/bash

# Define the directory where recordings are stored
RECORDING_DIR="/var/spool/asterisk/monitor/"

# Find and delete files older than XXXX days (change XXXX)
find "$RECORDING_DIR" -type f -mtime +XXXX -exec rm -f {} \;

# Optional: Log the deleted files
echo "$(date): Deleted call recordings older than XXXX days." >> /var/log/remove_recordings.log