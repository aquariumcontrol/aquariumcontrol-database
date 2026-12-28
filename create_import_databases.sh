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

# This script generates a series of SQL statements to create
# databases named aquarium_test_01 through aquarium_test_99.

# Specify the path to your SQL dump file.
DUMP_FILE="aquarium.sql"

# Check if the dump file exists.
if [ ! -f "$DUMP_FILE" ]; then
    echo "Error: The database dump file '$DUMP_FILE' was not found." >&2
    exit 1
fi

# Use a for loop to iterate from 1 to 99.
for i in $(seq 1 99); do
  # Use printf to format the number with a leading zero if it's a single digit.
  db_number=$(printf "%02d" $i)
  DATABASE_NAME="aquarium_test_${db_number}"

  # Create the database if it does not already exist.
  mariadb -e "CREATE DATABASE IF NOT EXISTS ${DATABASE_NAME};"

  # Import the SQL dump into the newly created database.
  echo "Importing data into ${DATABASE_NAME}..."
  mariadb "${DATABASE_NAME}" < "$DUMP_FILE"
  
  # Grant all privileges to the 'aquarium' user on the newly created database.
  mariadb -e "GRANT ALL PRIVILEGES ON ${DATABASE_NAME}.* TO 'aquarium'@'localhost';"
done

# Repeat above steps for production database:
# !!! CAUTION !!! This erases your production data.
#DATABASE_NAME="aquarium
#mariadb -e "CREATE DATABASE IF NOT EXISTS ${DATABASE_NAME};"
#mariadb "${DATABASE_NAME}" < "$DUMP_FILE"
#mariadb -e "GRANT ALL PRIVILEGES ON ${DATABASE_NAME}.* TO 'aquarium'@'localhost';"
  
echo "Database creation and data import complete."
