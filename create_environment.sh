#!/bin/bash

# Purpose: Sets up the directory structure and files for the submission reminder app.

# Prompt for user name with error handling 
read -p "Enter your name: " name
if [ -z "$name" ]; then
    echo "Error: Name cannot be empty."
    exit 1
fi

# Define the root directory 
dir="submission_reminder_${name}"

# Create directories with error handling 
mkdir -p "$dir/assets" "$dir/scripts" "$dir/config"
if [ $? -ne 0 ]; then
    echo "Error: Failed to create directories."
    exit 1
fi

# Populate config/config.env
cat << 'EOF' > "$dir/config/config.env"
# config file
ASSIGNMENT="Shell Navigation"
DAYS_REMAINING=2
EOF

# Populate scripts/functions.sh
cat << 'EOF' > "$dir/scripts/functions.sh"
#!/bin/bash

# Function to read submissions file and output students who have not submitted
function check_submissions {
    local submissions_file=$1
    echo "Checking submissions in $submissions_file"

    # Skip the header and iterate through the lines
    while IFS=, read -r student assignment status; do
        # Remove leading and trailing whitespace
	student=$(echo "$student" | xargs)
	assignment=$(echo "$assignment" | xargs)
	status=$(echo "$status" | xargs)

        # Check if assignment matches and status is 'not submitted' 
        if [[ "$assignment" == "$ASSIGNMENT" && "$status" == "not submitted" ]]; then
            echo "Reminder: $student has not submitted the $ASSIGNMENT assignment!" 
	fi
   done < <(tail -n +2 "$submissions_file") # Skip the header 
}
EOF

# Populate scripts/reminder.sh 
cat << 'EOF' > "$dir/scripts/reminder.sh"
#!/bin/bash

# Source environment variables and helper functions
source ./config/config.env source
source ./modules/functions.sh

# Path to the submissions file
submissions_file="./assets/submissions.txt"

# Print remaining time and run the reminder function
echo "Assignment: $ASSIGNMENT"
 echo "Days remaining to submit: $DAYS_REMAINING days" 
echo "--------------------------------------------"

check_submissions $submissions_file
EOF

# Populate assets/submissions.txt with provided content and five new records
cat << 'EOF' > "$dir/assets/submissions.txt"
student,assignment,submission status
Chinemerem,Shell Navigation,not submitted
Chiagoziem,Git,submitted
Divine,Shell Navigation,not submitted
Anissa,Shell Basics,submitted
Esther,Shell Navigation,not submitted
 Fred,Git,submitted
Chloe,Shell Navigation,not submitted
Hubert,Shell Navigation,submitted 
Arsenath,Shell Navigation,not submitted
EOF

# Create and populate scripts/startup.sh 
cat << 'EOF' > "$dir/scripts/startup.sh"
#!/bin/bash

# Purpose: Starts the submission reminder app by sourcing config and running reminder logic. 

# Change to scripts directory to match reminder.sh's relative paths
cd "$(dirname "${BASH_SOURCE[0]}")"

# Source config and functions with error handling
if [ -f "../config/config.env" ]; then 
    source ../config/config.env 
else
    echo "Error: config.env not found in ../config/" 
    exit 1
fi

if [ -f "./functions.sh" ]; then 
    source ./functions.sh
else
    echo "Error: functions.sh not found in ./scripts/" 
    exit 1
fi

# Run the reminder script
if [ -x "./reminder.sh" ]; then
    ./reminder.sh
else
    echo "Error: reminder.sh not found or not executable." 
    exit 1
fi
EOF

# Make all script (.sh) files executable
chmod +x "$dir/scripts"/*.sh
if [ $? -ne 0 ]; then
    echo "Error: Failed to make scripts executable."
    exit 1
fi

# Verify setup
echo "Environment setup complete in $dir"
 echo "To test, run: cd $dir/scripts && ./startup.sh"
