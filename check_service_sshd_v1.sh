#!/bin/bash

# Nagios exit codes
OK=0
WARNING=1
CRITICAL=2
UNKNOWN=3

# Check sshd status
if systemctl is-active --quiet sshd 2>/dev/null; then
    echo "OK - SSHD is running"
    exit $OK
else
    # Double-check using process (fallback)
    if pgrep -x "sshd" > /dev/null; then
        echo "WARNING - SSHD process running but systemctl reports inactive"
        exit $WARNING
    else
        echo "CRITICAL - SSHD is NOT running"
        exit $CRITICAL
    fi
fi
