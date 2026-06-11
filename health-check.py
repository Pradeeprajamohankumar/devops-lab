#!/usr/bin/env python3
# HTTP Health Check Script

import urllib.request
import datetime
import sys

SERVICES = [
    {"name": "Nginx", "url": "http://192.168.56.10"},
    {"name": "Google DNS", "url": "http://8.8.8.8"},
]

LOGFILE = "/var/log/health-check.log"

def check_service(name, url):
    timestamp = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    try:
        response = urllib.request.urlopen(url, timeout=5)
        status = response.getcode()
        message = f"[{timestamp}] OK: {name} is UP (HTTP {status})"
    except Exception as e:
        message = f"[{timestamp}] CRITICAL: {name} is DOWN! Error: {str(e)}"
    
    print(message)
    with open(LOGFILE, "a") as f:
        f.write(message + "\n")

# Run checks
for service in SERVICES:
    check_service(service["name"], service["url"])
