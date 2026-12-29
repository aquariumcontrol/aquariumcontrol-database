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
# Database Population Script for 'aquarium'
#
# Requirements:
# - MariaDB/MySQL client installed.
# - Python 3 installed with 'bcrypt' module (pip install bcrypt) for password hashing.
# ==============================================================================

DB_NAME="aquarium"
DB_HOST="localhost"

# --- Colors for output ---
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# --- Helper Functions ---

# Function to execute SQL
# Usage: exec_sql "SQL_QUERY" [suppress_errors]
exec_sql() {
    local query="$1"
    local suppress="$2"
    
    # Build the command array starting with the base command
    local cmd=(mysql -h"$DB_HOST" -u"$DB_USER")

    # Only add the password flag if DB_PASS is not empty
    if [ -n "$DB_PASS" ]; then
        cmd+=("-p$DB_PASS")
    fi

    # Add database name, non-interactive flag, and execute flag
    cmd+=("-D$DB_NAME" "-N" "-e" "$query")

    if [ "$suppress" == "true" ]; then
        "${cmd[@]}" 2>/dev/null
    else
        "${cmd[@]}"
    fi
}

# Function to ask Yes/No
ask_yes_no() {
    local prompt="$1"
    local response
    while true; do
        read -p "$prompt [y/n]: " response
        case "$response" in
            [Yy]* ) return 0;;
            [Nn]* ) return 1;;
            * ) echo "Please answer yes or no.";;
        esac
    done
}

# Validate integer or decimal number (e.g. 24, 24.5, -1.5)
is_number() {
    [[ "$1" =~ ^-?[0-9]+([.][0-9]+)?$ ]]
}

# Floating-point comparisons using awk (no external 'bc' dependency required)
float_gt() {
    awk -v a="$1" -v b="$2" 'BEGIN { exit !(a + 0 > b + 0) }'
}

float_lt() {
    awk -v a="$1" -v b="$2" 'BEGIN { exit !(a + 0 < b + 0) }'
}

# Check for Python and Bcrypt (Required for password requirement)
check_dependencies() {
    if ! python3 -c "import bcrypt" 2>/dev/null; then
        echo -e "${RED}Error: Python3 'bcrypt' module is missing.${NC}"
        echo "Please install it using: pip3 install bcrypt"
        exit 1
    fi
}

# ==============================================================================
# 1. Credentials Setup
# ==============================================================================

echo -e "${GREEN}--- Database Connection Setup ---${NC}"
echo "Please provide database credentials."
echo "Press Enter to use defaults (User: root, Password: <empty>)."

read -p "Database User [root]: " INPUT_USER
DB_USER=${INPUT_USER:-root}

read -s -p "Database Password: " DB_PASS
echo ""

# Verify Credentials
echo "Verifying credentials..."
VERIFY_CMD=(mysql -h"$DB_HOST" -u"$DB_USER")
if [ -n "$DB_PASS" ]; then
    VERIFY_CMD+=("-p$DB_PASS")
fi
VERIFY_CMD+=("-e" "exit")
if "${VERIFY_CMD[@]}" 2>/dev/null; then
    echo -e "${GREEN}Connection successful.${NC}"
else
    echo -e "${RED}Error: Unable to connect to MariaDB with provided credentials.${NC}"
    exit 1
fi

check_dependencies

# ==============================================================================
# 2. User Data Setup (Table: users)
# ==============================================================================

echo -e "\n${GREEN}--- User Configuration Setup ---${NC}"
if ask_yes_no "Do you wish to configure users?"; then

    # Option to erase existing data
    if ask_yes_no "Do you want to ERASE all existing user data?"; then
        exec_sql "DELETE FROM users;"
        echo "All users deleted."
    fi

    while true; do
        if ! ask_yes_no "Do you wish to add a new user?"; then
            break
        fi

        # Input Name
        while true; do
            read -p "Enter username (a-z and 0-9 only): " USER_NAME
            if [[ "$USER_NAME" =~ ^[a-z0-9]+$ ]]; then
                break
            else
                echo -e "${YELLOW}Invalid format. Only lowercase letters and numbers allowed.${NC}"
            fi
        done

        # Check if user exists
        USER_EXISTS=$(exec_sql "SELECT COUNT(*) FROM users WHERE name='$USER_NAME';")
        
        DO_INSERT=true
        if [ "$USER_EXISTS" -gt 0 ]; then
             if ask_yes_no "User '$USER_NAME' already exists. Overwrite?"; then
                DO_INSERT=true
             else
                DO_INSERT=false
             fi
        fi

        if [ "$DO_INSERT" == "true" ]; then
            read -s -p "Enter password for $USER_NAME: " USER_PASS
            echo ""
            
            # Generate Bcrypt Hash using Python
            HASH=$(USER_PASS="$USER_PASS" python3 -c "import bcrypt, os; print(bcrypt.hashpw(os.environ['USER_PASS'].encode('utf-8'), bcrypt.gensalt()).decode('utf-8'))")
            
            # Insert or Update
            if [ "$USER_EXISTS" -gt 0 ]; then
                exec_sql "UPDATE users SET password='$HASH' WHERE name='$USER_NAME';"
                echo "User updated."
            else
                exec_sql "INSERT INTO users (name, password) VALUES ('$USER_NAME', '$HASH');"
                echo "User added."
            fi
        fi
    done
fi

# ==============================================================================
# 3. Balling Dosing Configuration (Table: balling_set_vals)
# ==============================================================================

echo -e "\n${GREEN}--- Balling Dosing Configuration ---${NC}"
if ask_yes_no "Do you wish to configure Balling Dosing pumps?"; then

    # Option to erase existing data
    if ask_yes_no "Do you want to ERASE all existing dosing configuration?"; then
        exec_sql "DELETE FROM balling_set_vals;"
        echo "Configuration cleared."
    fi

    # Loop through pumps 1 to 4
    for PUMP_ID in {1..4}; do
        echo -e "\nConfiguring Pump ID: $PUMP_ID"
        
        # Check if user wants to configure this specific pump
        if ! ask_yes_no "Do you want to configure Pump $PUMP_ID?"; then
            continue
        fi

        # Check for existing entry
        ENTRY_EXISTS=$(exec_sql "SELECT COUNT(*) FROM balling_set_vals WHERE pump_id=$PUMP_ID;")
        
        if [ "$ENTRY_EXISTS" -gt 0 ]; then
            if ! ask_yes_no "Entry for Pump $PUMP_ID exists. Overwrite?"; then
                continue
            fi
        fi

        # Get values
        read -p "Enter Label (max 10 chars): " PUMP_LABEL
        read -p "Enter Dosing Speed (ml/sec): " PUMP_SPEED
        read -p "Enter Dosing Volume (ml): " PUMP_VOL

        # SQL Replace (handles insert or update logic based on logic manually)
        # Since no primary key was defined in the SQL dump for pump_id specifically (it's just a column),
        # we delete specific ID first to ensure clean state if overwriting.
        exec_sql "DELETE FROM balling_set_vals WHERE pump_id=$PUMP_ID;"
        exec_sql "INSERT INTO balling_set_vals (pump_id, label, dosing_speed, dosing_volume) VALUES ($PUMP_ID, '$PUMP_LABEL', $PUMP_SPEED, $PUMP_VOL);"
        echo "Pump $PUMP_ID configured."
    done
fi

# ==============================================================================
# 4. Heating Control Setup (Table: heating_set_vals)
# ==============================================================================

echo -e "\n${GREEN}--- Heating Control Setup ---${NC}"
if ask_yes_no "Do you wish to configure Heating Set Values?"; then

    EXISTING_ROWS=$(exec_sql "SELECT COUNT(*) FROM heating_set_vals;")

    if [ "$EXISTING_ROWS" -gt 0 ]; then
        if ask_yes_no "Existing heating data found. Erase it?"; then
            exec_sql "DELETE FROM heating_set_vals;"
        fi
    fi

    # Validation Loop: Off Temp MUST be HIGHER than On Temp
    while true; do
        read -p "Enter Heating Switch ON Temp (°C): " HEAT_ON
        read -p "Enter Heating Switch OFF Temp (°C): " HEAT_OFF

        if ! is_number "$HEAT_ON" || ! is_number "$HEAT_OFF"; then
            echo -e "${YELLOW}Error: Please enter valid numeric temperatures (e.g. 24 or 24.5).${NC}"
            continue
        fi

        # Check strict condition using awk (works without bc)
        if float_gt "$HEAT_OFF" "$HEAT_ON"; then
            exec_sql "INSERT INTO heating_set_vals (heating_switch_on_temp, heating_switch_off_temp) VALUES ($HEAT_ON, $HEAT_OFF);"
            echo "Heating values saved."
            break
        else
            echo -e "${YELLOW}Error: Switch OFF temp ($HEAT_OFF) must be HIGHER than Switch ON temp ($HEAT_ON). Please try again.${NC}"
        fi
    done
fi

# ==============================================================================
# 5. Ventilation Control Setup (Table: ventilation_set_vals)
# ==============================================================================

echo -e "\n${GREEN}--- Ventilation Control Setup ---${NC}"
if ask_yes_no "Do you wish to configure Ventilation Set Values?"; then

    EXISTING_ROWS=$(exec_sql "SELECT COUNT(*) FROM ventilation_set_vals;")

    if [ "$EXISTING_ROWS" -gt 0 ]; then
        if ask_yes_no "Existing ventilation data found. Erase it?"; then
            exec_sql "DELETE FROM ventilation_set_vals;"
        fi
    fi

    # Validation Loop: Off Temp MUST be LOWER than On Temp
    while true; do
        read -p "Enter Ventilation Switch ON Temp (°C): " VENT_ON
        read -p "Enter Ventilation Switch OFF Temp (°C): " VENT_OFF

        if ! is_number "$VENT_ON" || ! is_number "$VENT_OFF"; then
            echo -e "${YELLOW}Error: Please enter valid numeric temperatures (e.g. 26 or 25.5).${NC}"
            continue
        fi

        # Check strict condition using awk (works without bc)
        if float_lt "$VENT_OFF" "$VENT_ON"; then
            exec_sql "INSERT INTO ventilation_set_vals (ventilation_switch_on_temp, ventilation_switch_off_temp) VALUES ($VENT_ON, $VENT_OFF);"
            echo "Ventilation values saved."
            break
        else
            echo -e "${YELLOW}Error: Switch OFF temp ($VENT_OFF) must be LOWER than Switch ON temp ($VENT_ON). Please try again.${NC}"
        fi
    done
fi

# ==============================================================================
# 6. Actuator Schedule Setup (Table: schedule)
# ==============================================================================

echo -e "\n${GREEN}--- Actuator Schedule Setup ---${NC}"
if ask_yes_no "Do you wish to setup the default actuator schedule?"; then

    EXISTING_ROWS=$(exec_sql "SELECT COUNT(*) FROM schedule;")

    if [ "$EXISTING_ROWS" -gt 0 ]; then
        if ask_yes_no "Existing schedule data found. Erase it?"; then
            exec_sql "DELETE FROM schedule;"
            echo "Existing schedule cleared."
        fi
    fi

    # Insert Default Schedule values:
    # balling:      0:00 - 23:59, inactive
    # refill:       0:00 - 23:59, inactive
    # ventilation:  0:00 - 23:59, inactive
    # heating:      0:00 - 23:59, inactive

    echo "Inserting default schedules..."
    
    # We use INSERT IGNORE to prevent errors if data wasn't erased and duplicates exist.
    exec_sql "INSERT IGNORE INTO schedule (schedule_type, start_time, stop_time, is_active) VALUES ('balling', '00:00:00', '23:59:00', 0);"
    exec_sql "INSERT IGNORE INTO schedule (schedule_type, start_time, stop_time, is_active) VALUES ('refill', '00:00:00', '23:59:00', 0);"
    exec_sql "INSERT IGNORE INTO schedule (schedule_type, start_time, stop_time, is_active) VALUES ('ventilation', '00:00:00', '23:59:00', 0);"
    exec_sql "INSERT IGNORE INTO schedule (schedule_type, start_time, stop_time, is_active) VALUES ('heating', '00:00:00', '23:59:00', 0);"

    echo "Default schedule configured."
fi

echo -e "\n${GREEN}Database setup complete.${NC}"
