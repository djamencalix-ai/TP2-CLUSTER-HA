#!/bin/bash

VIP="192.168.56.200"

while true; do
    CODE=$(curl -s -o /dev/null -w '%{http_code}' \
        --max-time 0.4 "http://$VIP/health")
    echo "$(date '+%Y-%m-%d %H:%M:%S.%3N') $CODE"
    sleep 0.5
done
