#!/bin/bash

OK=0
WARNING=1
CRITICAL=2
UNKNOWN=3

# Check if systemctl exists
if ! command -v systemctl >/dev/null 2>&1; then
    echo "UNKNOWN - systemctl not found"
    exit $UNKNOWN
fi

STATUS=$(systemctl is-active sshd 2>/dev/null)

case "$STATUS" in
    active)
        echo "OK - SSHD is running"
        exit $OK
        ;;
    inactive|failed)
        if pgrep -x "sshd" > /dev/null; then
            echo "WARNING - SSHD process exists but service is $STATUS"
            exit $WARNING
        else
            echo "CRITICAL - SSHD is NOT running"
            exit $CRITICAL
        fi
        ;;
    *)
        echo "UNKNOWN - SSHD status: $STATUS"
        exit $UNKNOWN
        ;;
esac
