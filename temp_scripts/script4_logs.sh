#!/bin/bash

# ==============================================================================
# Script Name: script4_logs.sh
# Goal: Log File Analyzer
# Author: Gaurav
# Description: Processes a log file for a specific keyword. Reports the count 
# and displays the most recent occurrences.
# ==============================================================================

# Check if the log file path is provided as the first argument $1
if [ -z "$1" ]; then
    echo "Usage: $0 [log_file_path] [keyword]"
    echo "Example: $0 ./mock_root/var/log/syslog error"
    exit 1
fi

LOGFILE=$1
# Default the keyword to "error" if $2 is not provided
KEYWORD=${2:-"error"}

# Verify the log file exists and is readable
if [ ! -r "$LOGFILE" ]; then
    echo "Error: Log file '$LOGFILE' cannot be read."
    exit 1
fi

echo "=========================================================="
echo "          LOG ANALYZER: SEARCHING '$KEYWORD'            "
echo "=========================================================="

# Counter variable to keep track of matches
COUNT=0

# Loop through the log file line by line using a while-read loop
# We use grep -i to make the keyword search case-insensitive for thoroughness
while read -r LINE; do
    # Check if the line contains the keyword
    if echo "$LINE" | grep -qi "$KEYWORD"; then
        # Increment the counter if a match is found
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

# Report the total number of findings
echo "Total occurrences of '$KEYWORD' in $LOGFILE: $COUNT"

echo "----------------------------------------------------------"
echo "        LAST 5 MATCHING ENTRIES IN THE LOG                "
echo "----------------------------------------------------------"

# Use grep to find all matches, then tail to take the last 5
# Passing -i for case-insensitivity as done in the loop
grep -i "$KEYWORD" "$LOGFILE" | tail -n 5

echo "=========================================================="
echo "Log analysis finished at $(date)."
