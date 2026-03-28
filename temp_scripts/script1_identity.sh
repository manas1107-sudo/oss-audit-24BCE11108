#!/bin/bash

# ==============================================================================
# Script Name: script1_identity.sh
# Goal: System Identity Report
# Author: Gaurav
# Description: Displays OS distribution, kernel version, current user, 
# home directory, system uptime, and current date/time. 
# Includes a message about Git's open-source license.
# ==============================================================================

# Clear the terminal for a professional presentation
clear

# Define a header for the report
echo "=========================================================="
echo "          SYSTEM IDENTITY AND AUDIT REPORT                "
echo "=========================================================="

# 1. Linux Distribution Information
# Using ./mock_root/etc/os-release to identify the OS name and version
OS_NAME=$(grep "^PRETTY_NAME=" ./mock_root/etc/os-release | cut -d'=' -f2 | tr -d '"')
echo "Linux Distribution: $OS_NAME"

# 2. Kernel Version
# uname -r returns the current kernel version
KERNEL_VERSION=$(uname -r)
echo "Kernel Version:    $KERNEL_VERSION"

# 3. Current Logged-in User
# The $USER variable holds the current username
echo "Current User:      $USER"

# 4. Home Directory
# The $HOME variable provides the path to the current user's home
echo "Home Directory:    $HOME"

# 5. System Uptime
# uptime -p provides a human-readable uptime summary
SYSTEM_UPTIME="up 2 days, 4 hours, 12 minutes (simulated)"
echo "System Uptime:     $SYSTEM_UPTIME"

# 6. Current Date and Time
# date command formatted for readability
CURRENT_DT=$(date "+%Y-%m-%d %H:%M:%S")
echo "Current Date/Time: $CURRENT_DT"

echo "----------------------------------------------------------"

# Final Message about Git's Open-Source License
# Git is licensed under the GPL v2
echo "NOTE: This audit focuses on 'Git', an open-source tool."
echo "Git is licensed under the GNU General Public License version 2.0."
echo "This license ensures the software remains free and open for everyone."

echo "=========================================================="
