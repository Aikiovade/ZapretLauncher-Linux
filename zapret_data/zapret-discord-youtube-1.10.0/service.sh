#!/bin/bash
DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root"
  exit 1
fi

echo "ZAPRET SERVICE MANAGER"
echo "1. Install Service"
echo "2. Remove Services"
echo "3. Check Status"
echo "0. Exit"
read -p "Select option: " choice

case $choice in
  1)
    echo "Service installation is handled by ZapretLauncher GUI."
    ;;
  2)
    echo "Removing Zapret Service..."
    systemctl stop zapret
    systemctl disable zapret
    rm -f /etc/systemd/system/zapret.service
    systemctl daemon-reload
    echo "Service removed."
    ;;
  3)
    systemctl status zapret
    ;;
  0)
    exit 0
    ;;
  *)
    echo "Invalid option"
    ;;
esac
