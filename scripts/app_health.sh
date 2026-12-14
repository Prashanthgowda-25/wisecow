#!/bin/bash

URL="https://172.31.14.105:31495"

echo "======================================"
echo "      APPLICATION HEALTH CHECK"
echo "======================================"

HTTP_STATUS=$(curl -k -sS -o /dev/null \
  -w "%{http_code}" \
  --connect-timeout 5 \
  --max-time 10 \
  "$URL" 2>/dev/null)

if [ "$HTTP_STATUS" = "200" ]; then
    echo "Application Status: UP"
    echo "HTTP Status Code: $HTTP_STATUS"
else
    echo "Application Status: DOWN"
    echo "HTTP Status Code: $HTTP_STATUS"
fi

echo "======================================"
