#!/bin/bash
# init_firewall.sh - Setup iptables/nftables for zapret
# Routes traffic for ports 80, 443 and games to NFQUEUE 200

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root"
  exit 1
fi

# Clean existing rules in mangle for NFQUEUE 200
iptables -t mangle -D PREROUTING -p tcp --dport 80 -j NFQUEUE --queue-num 200 --queue-bypass 2>/dev/null
iptables -t mangle -D PREROUTING -p tcp --dport 443 -j NFQUEUE --queue-num 200 --queue-bypass 2>/dev/null
iptables -t mangle -D PREROUTING -p udp --dport 443 -j NFQUEUE --queue-num 200 --queue-bypass 2>/dev/null
iptables -t mangle -D POSTROUTING -p tcp --dport 80 -j NFQUEUE --queue-num 200 --queue-bypass 2>/dev/null
iptables -t mangle -D POSTROUTING -p tcp --dport 443 -j NFQUEUE --queue-num 200 --queue-bypass 2>/dev/null
iptables -t mangle -D POSTROUTING -p udp --dport 443 -j NFQUEUE --queue-num 200 --queue-bypass 2>/dev/null

# Game ports (common UDP/TCP ports for gaming if needed)
# iptables -t mangle -D POSTROUTING -p udp --dport 27015:27050 -j NFQUEUE --queue-num 200 --queue-bypass 2>/dev/null

echo "Applying new iptables rules for queue 200..."

# HTTP/HTTPS Prerouting
iptables -t mangle -I PREROUTING -p tcp --dport 80 -j NFQUEUE --queue-num 200 --queue-bypass
iptables -t mangle -I PREROUTING -p tcp --dport 443 -j NFQUEUE --queue-num 200 --queue-bypass
iptables -t mangle -I PREROUTING -p udp --dport 443 -j NFQUEUE --queue-num 200 --queue-bypass

# HTTP/HTTPS Postrouting (for local traffic)
iptables -t mangle -I POSTROUTING -p tcp --dport 80 -j NFQUEUE --queue-num 200 --queue-bypass
iptables -t mangle -I POSTROUTING -p tcp --dport 443 -j NFQUEUE --queue-num 200 --queue-bypass
iptables -t mangle -I POSTROUTING -p udp --dport 443 -j NFQUEUE --queue-num 200 --queue-bypass

echo "Firewall rules applied."
