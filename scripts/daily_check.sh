#!/bin/bash

echo "checking Disk space..."
df -h
echo ""

echo "checking Memory..."
free -m
echo ""

echo "restarting nginx.."
sudo systemctl restart nginx
echo ""