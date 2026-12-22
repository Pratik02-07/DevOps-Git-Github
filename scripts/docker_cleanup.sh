#!/bin/bash

echo "=== Docker Disk Cleanup ==="

# Check if Docker is installed and running
if ! systemctl is-active --quiet docker; then
    echo "❌ Docker service is not running."
    exit 1
fi

echo "--- Disk Usage Before Cleanup ---"
df -h / | awk 'NR==2 {print "Root Disk Used: " $3 " / " $2 " (" $5 ")"}'

echo ""
echo "Cleaning up stopped containers, unused networks, and dangling images..."
docker system prune -f

echo "Cleaning up unused build cache..."
docker builder prune -f

echo ""
echo "--- Disk Usage After Cleanup ---"
df -h / | awk 'NR==2 {print "Root Disk Used: " $3 " / " $2 " (" $5 ")"}'
echo "✅ Cleanup complete!"

