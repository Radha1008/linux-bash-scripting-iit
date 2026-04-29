#!/bin/bash

echo ":::::The system Overview:::::"
#Displays the system's name
echo "Hostname: $(hostname)"
# Displays date
echo "Current Date & Time: $(date)"
echo "_________________________________________________________________________________"

# Displays CPU utilization info
echo "----- CPU Performance Metrics -----"
# Idle CPU percentage
cpu_idle=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}')
# Calculate CPU usage (100 - cpu idle usage)
cpu_usage=$(echo "scale=2; 100 - $cpu_idle" | bc)
echo "CPU Utilization: ${cpu_usage}% (Active)"
echo "_________________________________________________________________________________"

# Displays Memory statistics info
echo "----- Memory Statistics -----"
# Capture total, used, and free memory
read total_memory used_memory free_memory <<< $(free -h | awk '/^Mem:/ {print $2, $3, $4}')
# Displays total memory available
echo "Total Memory: $total_memory"
# Displays memory in use
echo "Used Memory: $used_memory"
# Displays free memory available
echo "Free Memory: $free_memory"
echo "_________________________________________________________________________________"

# Displays disk space information
echo "----- Disk Space Analysis -----"
# Gets the total line for disk usage
disk_info=$(df -h --total | grep "total")
# Displays total disk size
echo "Total Disk Space: $(echo $disk_info | awk '{print $2}')"
# Displays used disk size
echo "Used Disk Space: $(echo $disk_info | awk '{print $3}')"
# Displays avialble disk size
echo "Available Disk Space: $(echo $disk_info | awk '{print $4}')"
# Displays disk usage percentage 
echo "Disk Usage Percentage: $(echo $disk_info | awk '{print $5}')"
echo "_________________________________________________________________________________"

# Displays network interface statistics
echo "----- Network Interface Status -----"
# Uses ip command to fetch network statistics
ip -s link | awk '/^[0-9]+: /{printf("\nNetwork Interface: %s\n", $2)} /RX/{printf("Packets Received: %s\n", $2)} /TX/{printf("Packets Transmitted: %s\n", $2)}'
echo "_________________________________________________________________________________"

# Displaying message to indicate completion of the process
echo ":::::Status Check Complete:::::"


