#!/usr/bin/env bash

# Configuration
THRESHOLD=80
TARGET_DIR="${1:-/}" # Defaults to root (/) or accepts a custom path as an argument

echo "=========================================="
echo " Disk Space Report - $(date '+%Y-%m-%d %H:%M:%S')"
echo " Hostname: $(hostname)"
echo "=========================================="

# 1. Display human-readable disk usage (excluding virtual filesystems)
echo -e "\n[1] Filesystem Usage Summary:"
df -h -x tmpfs -x devtmpfs --output=source,size,used,avail,pcent,target

# 2. Check partitions against the usage threshold
echo -e "\n[2] Threshold Alerts (Limit: ${THRESHOLD}%):"
ALERT_TRIGGERED=0

while read -r USAGE MOUNT; do
    # Strip the '%' sign for numeric comparison
    PERCENT=${USAGE%\%}
    if [ "$PERCENT" -ge "$THRESHOLD" ]; then
        echo "  [WARNING] $MOUNT is at ${USAGE} capacity!"
        ALERT_TRIGGERED=1
    fi
done < <(df -h -x tmpfs -x devtmpfs --output=pcent,target | tail -n +2)

if [ "$ALERT_TRIGGERED" -eq 0 ]; then
    echo "  [OK] All filesystems are below ${THRESHOLD}% usage."
fi

# 3. Show the top 5 largest directories in the target path
echo -e "\n[3] Top 5 Largest Directories in '$TARGET_DIR':"
du -hx --max-depth=1 "$TARGET_DIR" 2>/dev/null | sort -hr | head -n 6 | tail -n +2
echo "=========================================="

