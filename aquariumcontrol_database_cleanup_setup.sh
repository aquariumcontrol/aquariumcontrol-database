#!/bin/bash

# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Uwe Martin
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.

# ==============================================================================
# Script to create scheduled MariaDB events for multiple tables.
#
# This script will:
# 1. Use hardcoded configuration for each table's cleanup schedule.
# 2. Connect to the MariaDB server using the `mysql` command-line client.
# 3. Execute SQL commands to enable the event scheduler and create a
#    unique cleanup event for each table.
#
# This script requires no command-line input and is configured directly
# within the script.
#
# IMPORTANT: This script requires the `mysql` client to be installed.
# Ensure the MariaDB user has the necessary EVENT privileges.
# ==============================================================================

# --- Configuration ---
# You must set these variables to match your MariaDB server setup.
DB_USER="aquarium"
DB_PASS="4w4umx7AzdAwCXi7"
DB_NAME="aquarium"

# Default column name to use for time-based cleanup if not specified otherwise.
# (Matches 'timestamp' in balling_log, data, feed_log, refill_log)
DEFAULT_TIMESTAMP_COLUMN="timestamp"

# Define the tables to be cleaned and their retention periods in days.
declare -A TABLES_TO_CLEAN

TABLES_TO_CLEAN["balling_log"]=60
TABLES_TO_CLEAN["data"]=30
TABLES_TO_CLEAN["feed_log"]=90
TABLES_TO_CLEAN["refill_log"]=60
TABLES_TO_CLEAN["heating_stats"]=1000
TIMESTAMP_COLUMN="timestamp"

declare -A TABLE_COLUMNS
TABLE_COLUMNS["heating_stats"]="date"

# Check for required variables
if [ -z "$DB_USER" ] || [ -z "$DB_PASS" ] || [ -z "$DB_NAME" ]; then
    echo "Error: Missing MariaDB user, password, or database name."
    echo "Please update the configuration variables at the top of the script."
    exit 1
fi

# Build the dynamic SQL command using a here-document.
# The `<<EOF` syntax allows for multiline strings.
# Variables like TABLE_NAME and RETENTION_DAYS will be expanded by the shell.
# We must use `DELIMITER $$` and `DELIMITER ;` to define the event block.
# The `IF EXISTS` is a good practice to avoid errors if an event is re-created.
SQL_COMMAND=$(cat <<EOF
DELIMITER $$

-- Enable the event scheduler to ensure events actually run
SET GLOBAL event_scheduler = ON$$

# Loop to drop existing events first
$(for TABLE_NAME in "${!TABLES_TO_CLEAN[@]}"; do
    RETENTION_DAYS=${TABLES_TO_CLEAN[$TABLE_NAME]}
    EVENT_NAME="cleanup_old_${TABLE_NAME}_${RETENTION_DAYS}d"
    echo "DROP EVENT IF EXISTS \`${EVENT_NAME}\`;"
done)

# Loop to create new events
$(for TABLE_NAME in "${!TABLES_TO_CLEAN[@]}"; do
    RETENTION_DAYS=${TABLES_TO_CLEAN[$TABLE_NAME]}
    EVENT_NAME="cleanup_old_${TABLE_NAME}_${RETENTION_DAYS}d"
    
    # Determine the correct column name for this table
    if [ -n "${TABLE_COLUMNS[$TABLE_NAME]}" ]; then
        TARGET_COLUMN="${TABLE_COLUMNS[$TABLE_NAME]}"
    else
        TARGET_COLUMN="$DEFAULT_TIMESTAMP_COLUMN"
    fi

    cat <<EOM
CREATE EVENT \`${EVENT_NAME}\`
ON SCHEDULE EVERY 1 DAY
STARTS CURRENT_TIMESTAMP
ON COMPLETION PRESERVE
DO
BEGIN
    DELETE FROM \`${TABLE_NAME}\`
    WHERE \`${TARGET_COLUMN}\` < NOW() - INTERVAL ${RETENTION_DAYS} DAY;
END$$
EOM
done)

DELIMITER ;
EOF
)

# Use `mysql` to execute the SQL command.
echo "Attempting to create MariaDB events in database '${DB_NAME}'..."
echo "--------------------------------------------------------"

# The `<<<` is a "here string" that passes the SQL_COMMAND as standard input.
# The `mysql` command is piped into `mysql` for execution.
if echo "${SQL_COMMAND}" | mysql -u"${DB_USER}" -p"${DB_PASS}" "${DB_NAME}"; then
    echo "--------------------------------------------------------"
    echo "Success: MariaDB events have been created."
    echo "To verify, connect to your MariaDB server and run: SHOW EVENTS;"
else
    echo "--------------------------------------------------------"
    echo "Error: Failed to create MariaDB events. Check the following:"
    echo " - MariaDB user credentials and permissions (user needs the EVENT privilege)."
    echo " - The database, table, and column names are correct."
    echo " - MariaDB server is running and accessible."
fi

exit 0
