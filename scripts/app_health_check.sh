#!/bin/bash

# Application Health Checker

URL="${1:-https://localhost}"
LOG_FILE="$HOME/app_health.log"

# Check application HTTP status
HTTP_STATUS=$(curl -k -s -o /dev/null \
    -w "%{http_code}" \
    --connect-timeout 5 \
    --max-time 10 \
    "$URL")

# Check application status
if [[ "$HTTP_STATUS" =~ ^[23][0-9][0-9]$ ]]; then

    STATUS="UP"
    echo "Application Status: UP"
    echo "HTTP Status Code: $HTTP_STATUS"

else

    STATUS="DOWN"
    echo "Application Status: DOWN"
    echo "HTTP Status Code: ${HTTP_STATUS:-000}"

fi

# Save result to log file
echo "$(date) | URL: $URL | Status: $STATUS | HTTP: ${HTTP_STATUS:-000}" >> "$LOG_FILE"
