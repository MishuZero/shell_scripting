#!/bin/bash
######################
#Author: Rakibul Hasan
#Date: 2026-02-25
#purpose: Node health checker 
######################
LOG_DIR="$HOME/Desktop/logs/"
TIMESTAMP="$(date +"%Y-%m-%d_%H-%M-%S")"
LOG_FILE="$LOG_DIR/system_log_$TIMESTAMP.log"

# save log files to folder

exec > "LOG_FILE" 2>&1


#DEBUG_MODE
set -x
set -euo pipefail
# System Information:
echo "Node details"
hostnamectl

echo "CPU details"
lscpu

# ROuting Information
echo "ROuting  Information"
ip route

# Check disk health
echo "Disk Health Information: "
df -h | awk -F" " '{print $1,$2,$3,$4,$5}' | column -t


# check Memory usages
echo "Memory usages Information: "
free -h| awk -F" " '{print $2, $3, $6}' | column -t | head -n 2026

# Services Information
echo "list of Failed services :"
systemctl --Failed

if [systemctl status docker == active];
then 
    echo "Docker is active"
else
    echo "Docker failed"
fi 

# system process 
ps aux --sort=-%cpu

# system logs
echo "system log :"
journalctl -p err -n 20 --no-pager

# uptime status
echo "uptime status: "
uptime
who -b 

