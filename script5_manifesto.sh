#!/bin/bash

# ==============================================================================
# Script Name: script5_manifesto.sh
# Goal: Open Source Manifesto Generator
# Author: Manas
# Description: Interactively asks for user opinions on open source and 
# generates a personalized manifesto file.
# ==============================================================================

# Clear the screen to provide a focused interactive experience
clear

echo "=========================================================="
echo "          OPEN SOURCE MANIFESTO GENERATOR                 "
echo "=========================================================="
echo "Welcome! Please answer the following questions to build your philosophy."
echo ""


# read -p prompts the user and stores their input in the specified variable
read -p "1. Name an open-source tool you use regularly (e.g., Git, Linux): " TOOL_NAME
read -p "2. What does 'digital freedom' mean to you in one phrase? " FREEDOM_MEANING
read -p "3. If you could build any open-source project, what would it be? " BUILD_IDEA

# Concatenate the answers into a personalized paragraph
# We include the date command for a time-stamped entry
MANIFESTO="On $(date), I, $USER, declare that open source is vital. 
I regularly rely on tools like $TOOL_NAME because $FREEDOM_MEANING. 
My vision for the future of software involves building $BUILD_IDEA, 
ensuring that code remains a transparent and shared human resource."

# Output the final paragraph to the screen for immediate feedback
echo ""
echo "----------------------------------------------------------"
echo "        YOUR PERSONALIZED MANIFESTO                       "
echo "----------------------------------------------------------"
echo "$MANIFESTO"
echo "----------------------------------------------------------"

# Define the filename based on the current username
FILENAME="manifesto_${USER}.txt"

# Append the manifesto to the file using >> 
# This preserves previous entries if the script is run multiple times
echo "$MANIFESTO" >> "$FILENAME"

echo ""
echo "SUCCESS: Your manifesto has been saved to: $FILENAME"
echo "Keep advocating for open-source software!"
echo "=========================================================="
