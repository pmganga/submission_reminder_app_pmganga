# SUBMISSION REMINDER APP

The repository provides  scripts to set up and manage a student submission reminder application.

## Running the Application

1. **Set Up the Environment**: 
   - Run `./create_environment.sh`
   - Enter your name when prompted.
   - This creates `submission_reminder_{yourName}` with subdirectories (`assets/`, `scripts/`, `config/`) and all required files.

2. **Launching the App**:
   - Navigate to the scripts directory: `cd submission_reminder_{yourName}/scripts`
   - Run `./startup.sh`
   - This displays the current assignment, the days remaining, and a list of students who have not submitted.

3. **Update the Assignment**:
   - From the repository root, run `./copilot_shell_script.sh`
   - Enter your name and a new assignment title.
   - This updates `config/config.env`and reruns the app to show reminders for the new assignment.

## Additional Info to take note of
- Ensure all `.sh` files are executable (automatically handled by `create_environment.sh`) 
- `submissions.txt` contains sample records with at leats five additional students.
- For testing, add records/entries for the updated assignment in `assets/submission.txt`.
- If errors occur, check file permissions (`ls -l`) and paths, or debug with `bash -x' for tracing.
