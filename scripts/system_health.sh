#!/bin/bash

# System Health Monitoring Script

LOG_FILE="$HOME/system_health.log"

echo "===== SYSTEM HEALTH REPORT ====="
echo "Date: $(date)"
echo "--------------------------------"

# CPU Usage
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
CPU_USAGE=${CPU_USAGE%.*}

echo "CPU Usage       : ${CPU_USAGE}%"

# Memory Usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

echo "Memory Usage    : ${MEMORY_USAGE}%"

# Disk Usage
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Disk Usage      : ${DISK_USAGE}%"

# Running Processes
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "Running Process : ${PROCESS_COUNT}"

echo "--------------------------------"

# Health Status
if [ "$CPU_USAGE" -gt 80 ] || \
   [ "$MEMORY_USAGE" -gt 80 ] || \
   [ "$DISK_USAGE" -gt 80 ]; then

    echo "STATUS: WARNING - High resource usage"

else

    echo "STATUS: HEALTHY"

fi

echo "================================"

# Save report to log file
{
    echo "Date: $(date)"
    echo "CPU: ${CPU_USAGE}% | Memory: ${MEMORY_USAGE}% | Disk: ${DISK_USAGE}% | Processes: ${PROCESS_COUNT}"
} >> "$LOG_FILE"
chmod +x system_health.sh
./system_health.shchmod +x system_health.sh
./system_health.sh
