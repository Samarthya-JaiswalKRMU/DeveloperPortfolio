#!/bin/bash
# Author: Samarthya Jaiswal
# Description: Prints a system information report

echo "===== System Information Report ====="
echo "Name: Samarthya Jaiswal"
echo "Roll Number: 2601630016"
echo "Date: $(date)"

echo
echo "--- CPU ---"
lscpu | grep -E '^ *Model name:|^CPU\(s\):|Core\(s\) per socket:'

echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2; print "Used: " $3}'

echo
echo "--- Top 3 Processes by CPU ---"
ps aux | head -n 1
ps aux | tail -n +2 | sort -k3 -nr | head -n 3

echo
echo "Report generated successfully."
