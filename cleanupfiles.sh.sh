#!/bin/bash

#Checking if the directory and days parameter are provided
# If no. of arguments is not equal to 2, displays usage message and exits

if [ "$#" -ne 2 ]; then
	echo "Usage: $0 directory days"
	exit
fi

#This directory will be cleaned up by checking for old files
DIRECTORY=$1
#This is the number of days for the unused files
DAYS=$2

#Checking if the directory exists, else displays error message and exits
if [ ! -d "$DIRECTORY" ]; then
	echo "Directory does not exist: $DIRECTORY"
	exit 1
fi

#Displaying the message to specify the directory which is cleaned and the no. of days of the unused files
echo "Listing files in the  $DIRECTORY that hasn't been accessed in $DAYS days.."
#Listing the files to see what will be removed
find "$DIRECTORY" -type f -atime +$DAYS

#Asking the user for confirmation before deleting
echo "Do you want to delete these files? (yes/no)"
read CONFIRMATION

#User confirmation
if [ "$CONFIRMATION" = "yes" ]; then
	echo "Deleting the files..." #Displaying the message confirming the deletion
#-atime +$DAYS option finds the files which were accessed more than $DAYS ago
#rm command removes the file and \  terminates the exec command
	find "$DIRECTORY" -type f -atime +$DAYS -exec rm -f {} \;
	echo "Files deleted successfully"
else 
	echo "No files were deleted"
fi

#Confirmation message that the directory is cleaned
echo "Directory $DIRECTORY is cleaned"
