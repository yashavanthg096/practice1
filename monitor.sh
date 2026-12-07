#!/bin/bash

# Refresh interval in seconds
INTERVAL=5

while true; do
    clear
    echo "=================================================="
    echo " SYSTEM MONITOR - $(hostname) ($(date '+%Y-%m-%d %H:%M:%S'))"
    echo "=================================================="

    # Uptime & Load Average
    echo -e "\n[+] Uptime & Load Average:"
    uptime

    # CPU Usage
    echo -e "\n[+] CPU Usage:"
    top -bn1 | grep "Cpu(s)" | awk '{print "User: " $2 "% | System: " $4 "% | Idle: " $8 "%"}'

    # Memory Usage
    echo -e "\n[+] Memory Usage:"
    free -h | awk 'NR==1 || NR==2 {print $0}'

    # Disk Usage
    echo -e "\n[+] Disk Usage (Root & Mounted):"
    df -h --output=source,size,used,avail,pcent,target -x tmpfs -x devtmpfs

    # Top 5 Processes by Memory
    echo -e "\n[+] Top 5 Memory-Consuming Processes:"
    ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -n 6

    echo -e "\nRefreshing every ${INTERVAL}s... Press [Ctrl+C] to exit."
    sleep "$INTERVAL"
done

