#!/bin/bash
# Enhanced Process Monitor

echo "=== Process Monitor ==="
echo "Date: $(date)"
echo ""

echo "Top 5 processes by Memory usage:"
printf "%-8s %-8s %-6s %-6s %s\n" USER PID %CPU %MEM COMMAND
ps aux --sort=-%mem | head -6 | awk 'NR>1{printf "%-8s %-8s %-6s %-6s %s\n",$1,$2,$3,$4,$11}'

echo ""
echo "Top 5 processes by CPU usage:"
printf "%-8s %-8s %-6s %-6s %s\n" USER PID %CPU %MEM COMMAND
ps aux --sort=-%cpu | head -6 | awk 'NR>1{printf "%-8s %-8s %-6s %-6s %s\n",$1,$2,$3,$4,$11}'