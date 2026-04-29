# Linux Bash Scripting Assignment

**Type:** Individual Assignment
**Institution:** Illinois Institute of Technology

## Overview

This is an individual assignment focused on Linux shell scripting. I developed three bash scripts to automate common system administration tasks, along with a description document explaining each script's purpose and how it works.

## Contents

- `Script_Description.docx` - Written description of each script and its functionality
- `system_status_report.sh.sh` - Generates a system health overview
- `install_gimp.sh.sh` - Automates the installation of GIMP
- `cleanupfiles.sh.sh` - Cleans up old, unused files from a specified directory

## Scripts Overview

### system_status_report.sh.sh
Displays a real-time system overview including hostname, current date and time, CPU utilization, memory statistics (total, used, free), disk space usage, and network interface packet statistics.

### install_gimp.sh.sh
Automates the installation of GIMP using `apt-get`. The script checks if GIMP is already installed, updates the package list, installs GIMP, verifies the installation, and logs any errors encountered during the process.

### cleanupfiles.sh.sh
Accepts a directory path and a number of days as arguments. Lists files in the specified directory that have not been accessed within the given number of days, then prompts the user for confirmation before deleting them.
