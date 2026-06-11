#!/bin/bash
# My first DevOps script

echo "Server: $(hostname)"
echo "Date: $(date)"
echo "Uptime: $(uptime -p)"
echo "Disk Usage: $(df -h / | tail -1 | awk '{print $5}')"
echo "Memory Free: $(free -h | grep Mem | awk '{print $4}')"
