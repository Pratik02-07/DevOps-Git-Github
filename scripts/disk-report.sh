#!/bin/bash

REPORT="disk-report.txt"

# Overwrite or create a fresh report file
{
  echo "========================Disk-Report========================"
  lsblk
  echo ""

  echo "========================Disk-free=========================="
  df -h
  echo ""

  echo "========================Disk-usage========================="
  du -h --max-depth=1 2>/dev/null
} > "$REPORT"

# Display the generated report
cat "$REPORT"

