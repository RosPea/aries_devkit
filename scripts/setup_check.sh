#!/usr/bin/env bash

echo "System Setup Check"
echo "Hostname: $(hostname)"
echo "User: $USER"
echo "OS Info: $(uname -a)"
echo "Date: $(date)"

for TOOL in git python3 pip3 ros2; do
    if command -v "$TOOL" &>/dev/null; then
        echo "[OK] $TOOL"
    else
        echo "[MISSING] $TOOL"
    fi
done

FREE_DISK=$(df -BG / | awk 'NR==2 {print $4}' | sed 's/G//')

if [ "$FREE_DISK" -lt 5 ]; then
    echo "[LOW DISK] Disk Space: ${FREE_DISK} GB left"
else
    echo "Disk Space: ${FREE_DISK} GB free."
fi

echo "Check Complete"# Script optimization completed
