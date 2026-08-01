#!/bin/bash
QUEUE=200
MARK=0x40000000/0x40000000
TCP_PORTS="80,443,8443,2053,2083,2087,2096"
UDP_PORTS="443,19294:19344,50000:50100"
ACTION="$1"

add_rule() {
  local tbl="$1" chain="$2" proto="$3" ports="$4"
  local probe="iptables -t $tbl -C $chain -p $proto -m multiport --dports $ports -m connmark ! --mark $MARK -j NFQUEUE --queue-num $QUEUE"
  if $probe 2>/dev/null; then
    echo "exists: $tbl/$chain/$proto"
  else
    iptables -t $tbl -A $chain -p $proto -m multiport --dports $ports -m connmark ! --mark $MARK -j NFQUEUE --queue-num $QUEUE
    echo "added: $tbl/$chain/$proto"
  fi
}

del_rules() {
  iptables-save 2>/dev/null | awk -v q="$QUEUE" '
    /^\*/ { tbl=substr($0,2) }
    /^-A/ && $0 ~ "NFQUEUE" && $0 ~ "queue-num " q {
      line=$0; sub(/^-A /, "-t " tbl " -D ", line); print line
    }' | while read -r del; do eval "iptables $del" 2>/dev/null; done
  ip6tables-save 2>/dev/null | awk -v q="$QUEUE" '
    /^\*/ { tbl=substr($0,2) }
    /^-A/ && $0 ~ "NFQUEUE" && $0 ~ "queue-num " q {
      line=$0; sub(/^-A /, "-t " tbl " -D ", line); print line
    }' | while read -r del; do eval "ip6tables $del" 2>/dev/null; done
  echo "rules flushed"
}

case "$ACTION" in
  stop)
    del_rules
    ;;
  *)
    add_rule raw PREROUTING tcp "$TCP_PORTS"
    add_rule raw PREROUTING udp "$UDP_PORTS"
    add_rule mangle OUTPUT tcp "$TCP_PORTS"
    add_rule mangle OUTPUT udp "$UDP_PORTS"
    ip6tables -t raw -A PREROUTING -p tcp -m multiport --dports "$TCP_PORTS" -m connmark ! --mark $MARK -j NFQUEUE --queue-num $QUEUE 2>/dev/null || echo "v6 tcp prerouting skip"
    ip6tables -t raw -A PREROUTING -p udp -m multiport --dports "$UDP_PORTS" -m connmark ! --mark $MARK -j NFQUEUE --queue-num $QUEUE 2>/dev/null || echo "v6 udp prerouting skip"
    ip6tables -t mangle -A OUTPUT -p tcp -m multiport --dports "$TCP_PORTS" -m connmark ! --mark $MARK -j NFQUEUE --queue-num $QUEUE 2>/dev/null || echo "v6 tcp output skip"
    ip6tables -t mangle -A OUTPUT -p udp -m multiport --dports "$UDP_PORTS" -m connmark ! --mark $MARK -j NFQUEUE --queue-num $QUEUE 2>/dev/null || echo "v6 udp output skip"
    echo "rules installed"
    ;;
esac
