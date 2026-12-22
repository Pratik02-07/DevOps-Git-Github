#!/bin/bash

# List of systemd services to monitor (edit as needed)
SERVICES=("nginx" "docker" "ssh")
LOG_FILE="/var/log/service_watchdog.log"

timestamp() {
    date "+%Y-%m-%d %H:%M:%S"
}

for service in "${SERVICES[@]}"; do
    # Check if the service is active
    if systemctl is-active --quiet "$service"; then
        echo "[$(timestamp)] OK: $service is running."
    else
        echo "[$(timestamp)] WARNING: $service is DOWN. Attempting restart..." | tee -a "$LOG_FILE"
        
        # Attempt to restart the service
        sudo systemctl restart "$service"
        
        # Verify if the restart succeeded
        if systemctl is-active --quiet "$service"; then
            echo "[$(timestamp)] RECOVERED: $service restarted successfully." | tee -a "$LOG_FILE"
        else
            echo "[$(timestamp)] CRITICAL: Failed to restart $service!" | tee -a "$LOG_FILE"
        fi
    fi
done

