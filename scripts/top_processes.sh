#!/bin/bash

echo "=== Top 5 CPU Consuming Processes ==="
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo ""
echo "=== Top 5 Memory (RAM) Consuming Processes ==="
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -n 6

