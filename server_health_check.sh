#!/bin/bash

# Configuration
SERVERS_FILE="servers.txt"
SSH_USER="ubuntu"
SSH_KEY="$HOME/.ssh/id_rsa"
THRESHOLD=80

# Colors for readable output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

if [[ ! -f "$SERVERS_FILE" ]]; then
    echo -e "${RED}Error: $SERVERS_FILE not found.${NC}"
    echo "Create $SERVERS_FILE with one IP address or hostname per line."
    exit 1
fi

printf "%-20s %-10s %-15s %-15s\n" "SERVER" "PING" "ROOT DISK (%)" "STATUS"
echo "----------------------------------------------------------------"

while IFS= read -r host || [[ -n "$host" ]]; do
    # Skip empty lines and comments
    [[ -z "$host" || "$host" =~ ^# ]] && continue

    # 1. Ping Check (2 packets, 2-second timeout)
    if ping -c 2 -W 2 "$host" > /dev/null 2>&1; then
        ping_status="${GREEN}UP${NC}"
        
        # 2. Disk Usage Check via SSH
        disk_usage=$(ssh -n -i "$SSH_KEY" -o ConnectTimeout=5 -o StrictHostKeyChecking=no \
            "${SSH_USER}@${host}" "df -h / | awk 'NR==2 {print \$5}'" 2>/dev/null)

        if [[ -z "$disk_usage" ]]; then
            disk_display="SSH Failed"
            alert_status="${YELLOW}CHECK SSH${NC}"
        else
            disk_display="$disk_usage"
            usage_num=${disk_usage%\%}
            
            if (( usage_num >= THRESHOLD )); then
                alert_status="${RED}CRITICAL (>${THRESHOLD}%)${NC}"
            else
                alert_status="${GREEN}OK${NC}"
            fi
        fi
    else
        ping_status="${RED}DOWN${NC}"
        disk_display="N/A"
        alert_status="${RED}UNREACHABLE${NC}"
    fi

    printf "%-20s %-21b %-15s %-20b\n" "$host" "$ping_status" "$disk_display" "$alert_status"

done < "$SERVERS_FILE"
x
