
#!/bin/bash

# system_info.sh — System Information Script

# Author: IFFAH AMIRAH BINTI MUSTARI

LOG_FILE=~/linux_assignment/logs/system_log_$(date +%Y%m%d).log

{

  echo "==============================="

  echo "Welcome! Script run by: IFFAH AMIRAH BINTI MUSTARI"

  echo "==============================="

  echo ""

  echo "Date and Time: $(date)"

  echo ""

  echo "--- Disk Usage ---"

  df -h

  echo ""

  echo "--- Memory Usage ---"

  free -h

  echo ""

  echo "--- Top 5 Processes by CPU ---"

  ps aux --sort=-%cpu | head -6

} | tee "$LOG_FILE"

echo ""

echo "Output saved to: $LOG_FILE"

