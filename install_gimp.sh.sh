#!/bin/bash

echo "GIMP Installer"
echo ""

# Creating a log file for errors
LOG_FILE="install_gimp_error.log"

# Clearing the log file if it exists
> "$LOG_FILE"

# Function that displays error log
display_errors() {
# Log file for errors
LOG_FILE="install_gimp_error.log"

# Clearing the log file if it exists
> "$LOG_FILE"

# Function to display error log
display_errors() {
    if [ -s "$LOG_FILE" ]; then  # Check if log file is not empty
        echo "Errors occurred during the installation. Details:"
        cat "$LOG_FILE"  # Display the content of the log file
    else
        echo "No errors found."
    fi
}

# Updating the package list for latest information
echo "Updating package list..."
if ! sudo apt-get update -y 2>>"$LOG_FILE"; then
    echo "Failed to update package list."
    display_errors
    exit 1
fi

# Checking if GIMP is already installed
if command -v gimp >/dev/null 2>&1; then
    echo "GIMP is already installed."
    gimp_version=$(gimp --version)
    echo "Installed version: $gimp_version"
    exit 0
fi

# Installing GIMP
echo "Installing GIMP..."
if ! sudo apt-get install -y gimp 2>>"$LOG_FILE"; then
    echo "Failed to install GIMP."
    display_errors
    exit 1
fi

# Verifying the installation
echo "Verifying GIMP installation..."
if ! gimp_version=$(gimp --version 2>>"$LOG_FILE"); then
    echo "GIMP installation verification failed."
    display_errors
    exit 1
else
    echo "GIMP installed successfully. Version: $gimp_version"
fi

# End of script message
echo "      GIMP Installation Complete      "

    if [ -s "$LOG_FILE" ]; then  # Check if log file is not empty
        echo   "Errors occurred during the installation. Details:"
        cat "$LOG_FILE"  # Display the content of the log file
    else
        echo "No errors found."
    fi
}

