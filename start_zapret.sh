#!/bin/bash
# Лаунчер ZapretLauncher для KDE
cd /home/user/Загрузки/LinuxZapret
export DISPLAY=:1
export XAUTHORITY=/run/user/1000/xauth_XZTsfK
export DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
export XDG_RUNTIME_DIR=/run/user/1000
nohup python3 zapret_new.py > /tmp/zapret_app.log 2>&1 &
echo "ZapretLauncher запущен (PID $!)"
