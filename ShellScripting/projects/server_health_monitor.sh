#!/bin/bash
# Smart Server Health Monitor

# Configuration
CPU_THRESHOLD=80       # in percent
MEM_THRESHOLD=80       # in percent
DISK_THRESHOLD=80      # in percent
LOG_FILE="$HOME/server_health.log"

# Logging function
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# CPU Usage
cpu_load=$(uptime | awk -F'load average:' '{ print $2 }' | awk '{ print $1 }' | sed 's/,//')
cpu_percent=$(echo "$cpu_load * 100 / 1" | bc)

# Memory Usage
mem_usage=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

# Disk Usage
disk_usage=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')

# Display Results with color
echo -e "\n=== Server Health Monitor ==="
log_message "CPU Load: $cpu_percent%"
log_message "Memory Usage: $mem_usage%"
log_message "Disk Usage: $disk_usage%"

echo -e "CPU Load: $( [ $cpu_percent -gt $CPU_THRESHOLD ] && echo -e "\e[31m$cpu_percent%\e[0m" || echo -e "\e[32m$cpu_percent%\e[0m")"
echo -e "Memory Usage: $( [ $mem_usage -gt $MEM_THRESHOLD ] && echo -e "\e[31m$mem_usage%\e[0m" || echo -e "\e[32m$mem_usage%\e[0m")"
echo -e "Disk Usage: $( [ $disk_usage -gt $DISK_THRESHOLD ] && echo -e "\e[31m$disk_usage%\e[0m" || echo -e "\e[32m$disk_usage%\e[0m")"

# Alerts (optional email or notifications)
if [ $cpu_percent -gt $CPU_THRESHOLD ] || [ $mem_usage -gt $MEM_THRESHOLD ] || [ $disk_usage -gt $DISK_THRESHOLD ]; then
    log_message "ALERT: One or more metrics exceed threshold!"
    # Example: send email (uncomment and configure)
    # echo "Server Alert" | mail -s "Server Health Alert" user@example.com
fi

log_message "Server Health Check Complete."