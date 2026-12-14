#!/bin/bash

echo "======================================"
echo "       SYSTEM HEALTH MONITOR"
echo "======================================"

# CPU Usage
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
echo "CPU Usage: ${CPU_USAGE}%"

# Memory Usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.2f", $3/$2 * 100}')
echo "Memory Usage: ${MEMORY_USAGE}%"

# Disk Usage
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk Usage: ${DISK_USAGE}%"

# Running Process Count
PROCESS_COUNT=$(ps -e --no-headers | wc -l)
echo "Running Processes: ${PROCESS_COUNT}"

echo "======================================"

# Threshold Alerts
if (( $(echo "$CPU_USAGE > 80" | bc -l) )); then
    echo "ALERT: High CPU Usage!"
fi

if (( $(echo "$MEMORY_USAGE > 80" | bc -l) )); then
    echo "ALERT: High Memory Usage!"
fi

if (( DISK_USAGE > 80 )); then
    echo "ALERT: High Disk Usage!"
fi

if (( PROCESS_COUNT > 300 )); then
    echo "ALERT: High Process Count!"
fi

echo "Health Check Completed."
