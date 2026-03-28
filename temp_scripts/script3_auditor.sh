#!/bin/bash

# ==============================================================================
# Script Name: script3_auditor.sh
# Goal: Disk and Permission Auditor
# Author: Gaurav
# Description: Loops through a list of directories including system and 
# Git-specific paths. Reports size, ownership, and permissions.
# ==============================================================================

# Define the set of directories to be audited as an array
DIRECTORIES=("/etc" "./mock_root/var/log" "/home" "./mock_root/usr/bin" "./mock_root/tmp" "./mock_root/usr/share/doc/git" "$HOME/.config/git")

echo "=========================================================="
echo "          DISK AND PERMISSION AUDIT REPORT                "
echo "=========================================================="

# Header for the table output
printf "%-25s %-10s %-10s %-15s\n" "Directory Path" "Size" "Owner" "Permissions"
echo "----------------------------------------------------------"

# Iterate through each directory in the list
for DIR in "${DIRECTORIES[@]}"; do
    # Check if the directory exists using -d
    if [ -d "$DIR" ]; then
        # du -sh calculates the size in human-readable format
        # awk '{print $1}' extracts only the size field from du output
        SIZE=$(du -sh "$DIR" 2>/dev/null | awk '{print $1}')
        
        # ls -ld displays details for the directory itself, not its contents
        # awk '{print $3}' extracts the owner (3rd column)
        # awk '{print $1}' extracts the permissions (1st column)
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        
        # Display the information in a formatted manner
        printf "%-25s %-10s %-10s %-15s\n" "$DIR" "$SIZE" "$OWNER" "$PERMS"
    else
        # Report if the directory is missing
        printf "%-25s %-10s %-10s %-15s\n" "$DIR" "N/A" "System" "Directory Missing"
    fi
done

echo "=========================================================="
echo "Audit completed. Review the permissions carefully."
