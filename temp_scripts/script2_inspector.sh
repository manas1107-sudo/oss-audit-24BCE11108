#!/bin/bash

# ==============================================================================
# Script Name: script2_inspector.sh
# Goal: FOSS Package Inspector
# Author: Gaurav
# Description: Checks if git is installed, finds its version, and prints 
# short philosophies about common FOSS packages using a case statement.
# ==============================================================================

# Function to check git on Debian-based systems
check_dpkg() {
    # dpkg -l lists packages; grep filters for git and looks for the 'ii' (installed) status
    if dpkg -l | grep -q "^ii  git "; then
        echo "Git is INSTALLED (detected via dpkg)."
        # Extract version using dpkg-query
        VERSION=$(dpkg-query -W -f='${Version}' git)
        echo "Current Version: $VERSION"
    else
        echo "Git is NOT found via dpkg."
    fi
}

# Function to check git on RHEL-based systems
check_rpm() {
    # rpm -q checks if the package is installed
    if rpm -q git &> /dev/null; then
        echo "Git is INSTALLED (detected via rpm)."
        # Extract version using rpm query
        VERSION=$(rpm -q --queryformat '%{VERSION}' git)
        echo "Current Version: $VERSION"
    else
        echo "Git is NOT found via rpm."
    fi
}

echo "=========================================================="
echo "          FOSS PACKAGE INSPECTOR: GIT AUDIT               "
echo "=========================================================="

# Determine which package manager to use
if [ -f ./mock_root/etc/debian_version ]; then
    # Debian/Ubuntu system detected
    check_dpkg
elif [ -f ./mock_root/etc/redhat-release ]; then
    # CentOS/RHEL system detected
    check_rpm
else
    # Fallback to 'type' command if package manager is unknown
    if type git &> /dev/null; then
        echo "Git is INSTALLED (detected via command path)."
        git --version
    else
        echo "Git is NOT found on this system."
    fi
fi

echo "----------------------------------------------------------"
echo "        OPEN SOURCE PACKAGE PHILOSOPHIES                  "
echo "----------------------------------------------------------"

# List of packages to provide philosophy notes for
PACKAGES=("git" "httpd" "mysql" "firefox")

for PKG in "${PACKAGES[@]}"; do
    # Using a case statement to print philosophies as requested
    case $PKG in
        "git")
            echo "- git: Distributed version control designed for speed and data integrity."
            ;;
        "httpd")
            echo "- httpd: The Apache server, a cornerstone of the world wide web's growth."
            ;;
        "mysql")
            echo "- mysql: The world's most popular open-source relational database."
            ;;
        "firefox")
            echo "- firefox: A browser committed to privacy and keeping the web open/accessible."
            ;;
        *)
            echo "- $PKG: An essential tool in the open-source ecosystem."
            ;;
    esac
done

echo "=========================================================="
