#!/bin/bash

# MySQL/MariaDB credentials (change DB_PASS only)
DB_USER="root"
DB_PASS="your_password"
DB_NAME="asteriskcdrdb"

# MySQL command to delete CDRs older than XXXX days (change XXXX)
mysql -u$DB_USER -p$DB_PASS -D$DB_NAME -e "DELETE FROM cdr WHERE calldate < NOW() - INTERVAL XXXX DAY;"

# Optional: Log the deleted CDRs
echo "$(date): Deleted CDRs older than XXXX days." >> /var/log/remove_cdrs.log