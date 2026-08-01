#!/bin/bash
DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root"
  exit 1
fi

echo "Running tests..."

TARGETS=("discord.com" "youtube.com" "1.1.1.1")

for target in "${TARGETS[@]}"; do
    echo "Testing $target..."
    curl -s -I -m 5 "https://$target" > /dev/null
    if [ $? -eq 0 ]; then
        echo "[OK] HTTP access to $target"
    else
        echo "[FAIL] Cannot access $target"
    fi
    ping -c 1 -W 1 "$target" > /dev/null
    if [ $? -eq 0 ]; then
        echo "[OK] Ping to $target"
    else
        echo "[FAIL] Ping to $target"
    fi
done

echo "Tests finished."
