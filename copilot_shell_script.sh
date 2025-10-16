#!/bin/bash

# Purpose: Updates the ASSIGNMENT in config.env and reruns the reminder app.

# Prompt for user name with error handling
read -p "Enter your name: " name
if [ -z "$name" ]; then 
    echo "Error: Name cannot be empty."
    exit 1
fi

# Define the directory
dir="submission_reminder_${name}"

# Check if directory exists
if [ ! -d "$dir" ]; then
    echo "Error: Directory $dir not found. Run create_environment.sh first." 
    exit 1
fi

# Prompt for new assignment with error handling
read -p "Enter the assignment name: " assign
if [ -z "$assign" ]; then
    echo "Error: Assignment name cannot be empty." 
    exit 1
fi

# Update ASSIGNMENT in config env
if [ -f "$dir/config/config.env" ]; then
    sed -i'' "s/^ASSIGNMENT=.*/ASSIGNMENT=\"$assign\"/" "$dir/config/config.env" 
    if [ $? -ne 0 ]; then 
        echo "Error: Failed to update config.env." 
        exit 1
    fi
else
    echo "Error: config.env not found in $dir/config/" 
    exit 1
fi

# Rerun startup.sh
cd "$dir/scripts" 
if [ -x "./startup.sh" ]; then 
    ./startup.sh
else
    echo "Error: startup.sh not found or not executable." 
    exit 1
fi
