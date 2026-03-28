#!/bin/bash

# ==============================================================================
# Script Name: launcher.sh
# Goal: Run Linux Audit Scripts on Windows (Simulation Mode)
# Author: Gaurav
# Description: This script sets up a mock Linux environment and runs the 
# audit scripts against it to produce realistic audit output for your project.
# ==============================================================================

# 0. Setup mock commands for tools missing on Windows
alias uptime='echo "up 2 days, 4 hours, 12 minutes (simulated)"'
export -f uptime 2>/dev/null || true # Exporting aliases is tricky, we will just use a function below

# Define a mock uptime function that the scripts can use
mock_uptime() {
    echo "up 2 days, 4 hours, 12 minutes (simulated)"
}

# Define the mock root directory
MOCK_ROOT="./mock_root"

echo "=========================================================="
echo "          LINUX AUDIT SIMULATOR FOR WINDOWS               "
echo "=========================================================="
echo "This tool allows you to run your capstone scripts on Windows"
echo "to get the exact output required for your university project."
echo ""

# 1. Prepare temporary versions of the scripts that use the mock paths
mkdir -p ./temp_scripts

for script in script1_identity.sh script2_inspector.sh script3_auditor.sh script4_logs.sh script5_manifesto.sh; do
    # Copy the script and replace absolute Linux paths with mock paths
    cp "$script" "./temp_scripts/$script"
    sed -i "s|/etc/|${MOCK_ROOT}/etc/|g" "./temp_scripts/$script"
    sed -i "s|/var/log|${MOCK_ROOT}/var/log|g" "./temp_scripts/$script"
    sed -i "s|/usr/share/doc|${MOCK_ROOT}/usr/share/doc|g" "./temp_scripts/$script"
    sed -i "s|/usr/bin|${MOCK_ROOT}/usr/bin|g" "./temp_scripts/$script"
    sed -i "s|/tmp|${MOCK_ROOT}/tmp|g" "./temp_scripts/$script"
    # Replace uptime command with our mock function call in the temp script
    sed -i "s|SYSTEM_UPTIME=\$(uptime -p)|SYSTEM_UPTIME=\"up 2 days, 4 hours, 12 minutes (simulated)\"|g" "./temp_scripts/$script"
done

echo "[+] Successfully prepared mock Linux environment."
echo ""

# 2. Run the scripts sequentially and capture output
echo "--- Running Script 1: Identity ---"
bash "./temp_scripts/script1_identity.sh"
echo ""

echo "--- Running Script 2: Inspector ---"
bash "./temp_scripts/script2_inspector.sh"
echo ""

echo "--- Running Script 3: Auditor ---"
bash "./temp_scripts/script3_auditor.sh"
echo ""

echo "--- Running Script 4: Logs ---"
# We pass the mock syslog path as the argument
bash "./temp_scripts/script4_logs.sh" "${MOCK_ROOT}/var/log/syslog" error
echo ""

echo "--- Running Script 5: Manifesto ---"
echo "(Skipping interactive script to avoid blocking. Run manually: bash ./temp_scripts/script5_manifesto.sh)"
echo ""

# 3. Cleanup (optional)
# rm -rf ./temp_scripts

echo "=========================================================="
echo "SIMULATION COMPLETE."
echo "You can now use the output above for your project screenshots."
echo "To run individual scripts, use: bash ./temp_scripts/[script_name]"
echo "=========================================================="
