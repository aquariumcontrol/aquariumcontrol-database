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
# 1. Prompt interactively for MariaDB connection credentials (default: root via
#    local socket, database 'aquarium') so no passwords are stored in the file.
# 2. Enable MariaDB's global event_scheduler (requires SUPER/EVENT privileges,
#    which 'root' already has when run with sudo).
# 3. Create daily recurring cleanup events for each configured log/telemetry table.
#
# IMPORTANT: Requires the `mysql` client to be installed.
# ==============================================================================

set -euo pipefail

# --- Colors for output ---
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

DB_HOST="${DB_HOST:-localhost}"

# --- Interactive Credentials Setup ---
echo -e "${GREEN}--- Database Cleanup Event Setup ---${NC}"
echo "Please provide MariaDB administrator credentials (needs SUPER and EVENT privileges)."
echo "Press Enter to use defaults (Database: aquarium, User: root, Password: <empty>)."

read -r -p "Database Name [aquarium]: " INPUT_DB
DB_NAME="${INPUT_DB:-aquarium}"

read -r -p "Database User [root]: " INPUT_USER
DB_USER="${INPUT_USER:-root}"

read -r -s -p "Database Password: " DB_PASS
echo ""

# Build base mysql command array (only pass -p when DB_PASS is non-empty)
MYSQL_CMD=(mysql -h"$DB_HOST" -u"$DB_USER")
if [ -n "$DB_PASS" ]; then
    MYSQL_CMD+=("-p$DB_PASS")
fi

# Verify Credentials & Database Access
echo "Verifying credentials..."
if "${MYSQL_CMD[@]}" -D"$DB_NAME" -e "SELECT 1;" >/dev/null 2>&1; then
    echo -e "${GREEN}Connection successful.${NC}"
else
    echo -e "${RED}Error: Unable to connect to MariaDB database '${DB_NAME}' as '${DB_USER}'.${NC}"
    exit 1
fi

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

declare -A TABLE_COLUMNS
TABLE_COLUMNS["heating_stats"]="date"

# Build the dynamic SQL command using a here-document.
# The `<<EOF` syntax allows for multiline strings.
# Variables like TABLE_NAME and RETENTION_DAYS will be expanded by the shell.
# We must use `DELIMITER $$` and `DELIMITER ;` to define the event block.
SQL_COMMAND=$(cat <<EOF
DELIMITER $$

-- Enable the event scheduler to ensure events actually run
SET GLOBAL event_scheduler = ON$$

$(for TABLE_NAME in "${!TABLES_TO_CLEAN[@]}"; do
    RETENTION_DAYS=${TABLES_TO_CLEAN[$TABLE_NAME]}
    EVENT_NAME="cleanup_old_${TABLE_NAME}_${RETENTION_DAYS}d"
    echo "DROP EVENT IF EXISTS \`${EVENT_NAME}\`$$"
done)

$(for TABLE_NAME in "${!TABLES_TO_CLEAN[@]}"; do
    RETENTION_DAYS=${TABLES_TO_CLEAN[$TABLE_NAME]}
    EVENT_NAME="cleanup_old_${TABLE_NAME}_${RETENTION_DAYS}d"

    if [ -n "${TABLE_COLUMNS[$TABLE_NAME]:-}" ]; then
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

if printf '%s\n' "${SQL_COMMAND}" | "${MYSQL_CMD[@]}" "${DB_NAME}"; then
    echo "--------------------------------------------------------"
    echo -e "${GREEN}Success: MariaDB events have been created.${NC}"
    echo "To verify, connect to your MariaDB server and run: SHOW EVENTS FROM \`${DB_NAME}\`;"
else
    echo "--------------------------------------------------------"
    echo -e "${RED}Error: Failed to create MariaDB events.${NC} Check the following:"
    echo " - MariaDB user '${DB_USER}' has SUPER and EVENT privileges (default 'root' via sudo has both)."
    echo " - The database '${DB_NAME}', table, and column names are correct."
    echo " - MariaDB server is running and accessible."
    exit 1
fi

exit 0
