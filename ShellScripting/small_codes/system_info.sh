#!/bin/bash
# System info fetcher
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"
echo "Memory usage:"
free -h
