#!/bin/bash

# Use the first argument as the port, or ask the user
PORT=$1

if [ -z "$PORT" ]; then
    read -p "Enter port number to check: " PORT
fi

# Validate that the input is a number
if ! [[ "$PORT" =~ ^[0-9]+$ ]]; then
    echo "❌ Invalid port number."
    exit 1
fi

echo "=== Checking Port $PORT ==="

# Check listening TCP/UDP ports using ss
RESULT=$(sudo ss -tulnp | grep -w ":$PORT")

if [ -z "$RESULT" ]; then
    echo "✅ Port $PORT is FREE (not in use)."
else
    echo "⚠️  Port $PORT is IN USE:"
    echo "$RESULT"
fi

