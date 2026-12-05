#!/bin/bash

echo "===== SERVER HEALTH REPORT ====="
echo

echo "Date and Time:"
date
echo

echo "Hostname:"
hostname
echo

echo "System Uptime:"
uptime
echo

echo "Memory Usage:"
free -h
echo

echo "Root Disk Usage:"
df -h /
echo

echo "Kernel:"
uname -r
echo

echo "Apache Service:"
if systemctl is-active --quiet httpd; then
    echo "Apache is RUNNING"
else
    echo "Apache is NOT RUNNING"
fi
echo

echo "Local Website Test:"
if curl -fsS -o /dev/null http://localhost; then
    echo "Website is RESPONDING"
else
    echo "Website is NOT RESPONDING"
fi
echo

echo "===== REPORT COMPLETE ====="
