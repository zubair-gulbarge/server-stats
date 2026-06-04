#!/bin/bash

# ==============================================================================
# Script Name: server-stats.sh
# Description: A simple script to analyze basic server performance stats.
# Author: [Your Name Here]
# ==============================================================================

# Output formatting variables
DIVIDER="======================================================================"

echo "$DIVIDER"
echo "                    SERVER PERFORMANCE STATS"
echo "$DIVIDER"
echo ""

# ------------------------------------------------------------------------------
# 1. OS Details & Uptime (Stretch Goal)
# ------------------------------------------------------------------------------
echo "--- SYSTEM INFO ---"
# Extract the OS name from /etc/os-release
OS_VERSION=$(grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2)
echo "OS Version:   $OS_VERSION"
# Print human-readable uptime
echo "Uptime:       $(uptime -p)"
# Extract load average from uptime command
LOAD_AVG=$(uptime | awk -F'load average:' '{ print $2 }' | xargs)
echo "Load Average: $LOAD_AVG"
echo ""

# ------------------------------------------------------------------------------
# 2. Total CPU Usage
# ------------------------------------------------------------------------------
echo "--- CPU USAGE ---"
# Use 'top' to get CPU stats in batch mode, grab the Cpu line, extract idle time ($8), and subtract from 100
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
echo "Total CPU Usage: $CPU_USAGE%"
echo ""

# ------------------------------------------------------------------------------
# 3. Total Memory Usage (Free vs Used including percentage)
# ------------------------------------------------------------------------------
echo "--- MEMORY USAGE ---"
# Use 'free -m' to get stats in MB. NR==2 targets the memory row.
free -m | awk 'NR==2{printf "Total: %s MB\nUsed:  %s MB (%.2f%%)\nFree:  %s MB\n", $2, $3, $3*100/$2, $4}'
echo ""

# ------------------------------------------------------------------------------
# 4. Total Disk Usage (Free vs Used including percentage)
# ------------------------------------------------------------------------------
echo "--- DISK USAGE (Root /) ---"
# Use 'df -h' for human-readable sizes. $NF=="/" ensures we only look at the root directory.
df -h / | awk '$NF=="/"{printf "Total: %s\nUsed:  %s (%s)\nFree:  %s\n", $2, $3, $5, $4}'
echo ""

# ------------------------------------------------------------------------------
# 5. Top 5 Processes by CPU Usage
# ------------------------------------------------------------------------------
echo "--- TOP 5 PROCESSES BY CPU USAGE ---"
# Use 'ps' to format output, sort descending by CPU, and grab top 6 rows (1 header + 5 processes)
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo ""

# ------------------------------------------------------------------------------
# 6. Top 5 Processes by Memory Usage
# ------------------------------------------------------------------------------
echo "--- TOP 5 PROCESSES BY MEMORY USAGE ---"
# Use 'ps' to format output, sort descending by MEM, and grab top 6 rows (1 header + 5 processes)
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
echo ""

# ------------------------------------------------------------------------------
# 7. Logged-in Users & Failed Logins (Stretch Goal)
# ------------------------------------------------------------------------------
echo "--- USER ACTIVITY ---"
echo "Currently Logged-in Users:"
who | awk '{print "- " $1 " (Terminal: " $2 ", IP: " $5 ")"}'
echo ""

# Check for failed logins in the auth/secure log (requires sudo privileges for this specific check)
# Note: Ubuntu/Debian uses /var/log/auth.log. RHEL/CentOS uses /var/log/secure.
if [ -r /var/log/auth.log ]; then
    FAILED_LOGINS=$(grep "Failed password" /var/log/auth.log | wc -l)
    echo "Failed Login Attempts: $FAILED_LOGINS (from /var/log/auth.log)"
elif [ -r /var/log/secure ]; then
    FAILED_LOGINS=$(grep "Failed password" /var/log/secure | wc -l)
    echo "Failed Login Attempts: $FAILED_LOGINS (from /var/log/secure)"
else
    echo "Failed Login Attempts: Log file not readable (requires sudo or different OS path)."
fi
echo ""
echo "$DIVIDER"