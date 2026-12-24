
#!/bin/bash

logfile="${1:-sample_auth.log}"

valid_file() {
    if [[ ! -f "$logfile" || ! -r "$logfile" ]]; then
        echo "Log file does not exist or is not readable: $logfile"
        exit 1
    fi
}

show_summary() {
    echo "===================================================="
    echo "AUTH LOG REPORT"
    echo "===================================================="
    echo "File name: $logfile"
    echo "Total lines: $(wc -l < "$logfile")"
    echo "Failed logins: $(grep -c -i 'failed password' "$logfile")"
    echo "Accepted logins: $(grep -c -i 'accepted' "$logfile")"
    echo "===================================================="
}

check_failed() {
    echo ""
    echo "===================================================="
    echo "FAILED LOGINS AND ATTACKING IPs"
    echo "===================================================="
    echo "[1] Failed SSH logins (Count & IP)"
    grep -i "failed password" "$logfile" | grep -oP 'from \K[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' | sort | uniq -c | sort -nr
}

check_accepted() {
    echo ""
    echo "===================================================="
    echo "ACCEPTED LOGINS"
    echo "===================================================="
    grep -i "accepted" "$logfile"
}

valid_file
show_summary
check_failed
check_accepted

