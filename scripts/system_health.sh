#!/usr/bin/env bash
set -eo pipefail

cpu_limit=${CPU_LIMIT:-80}
memory_limit=${MEMORY_LIMIT:-80}
disk_limit=${DISK_LIMIT:-85}
process_limit=${PROCESS_LIMIT:-300}
disk_path=${1:-/}

for limit in "$cpu_limit" "$memory_limit" "$disk_limit" "$process_limit"; do
    if [[ ! $limit =~ ^(0|[1-9][0-9]*)$ ]]; then
        echo "Thresholds must be non-negative integers" >&2
        exit 2
    fi
done

# Linux reports cumulative CPU time. Sample twice to get one second of usage.
cpu_sample() {
    awk '/^cpu / {
        for (i = 2; i <= 9; i++) total += $i
        printf "%.0f %.0f\n", total, $5 + $6
        exit
    }' /proc/stat
}

read -r total1 idle1 < <(cpu_sample)
sleep 1
read -r total2 idle2 < <(cpu_sample)
elapsed=$((total2 - total1))
cpu=$((100 * (elapsed - idle2 + idle1) / elapsed))
memory=$(awk '/^MemTotal:/ {total=$2} /^MemAvailable:/ {available=$2}
    END {print int(100 * (total - available) / total)}' /proc/meminfo)
disk=$(df -P -- "$disk_path" | awk 'NR == 2 {print $5 + 0}')
processes=$(ps -e -o pid= | wc -l)

result=0
check() {
    local name=$1 value=$2 limit=$3 unit=$4
    echo "$name: $value$unit"
    if (( value > limit )); then
        echo "ALERT: $name exceeds $limit$unit"
        result=1
    fi
}

check CPU "$cpu" "$cpu_limit" "%"
check Memory "$memory" "$memory_limit" "%"
check "Disk ($disk_path)" "$disk" "$disk_limit" "%"
check Processes "$processes" "$process_limit" ""
exit "$result"
