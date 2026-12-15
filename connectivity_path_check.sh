#!/usr/bin/env bash
# Check DNS + ICMP reachability and optionally trace route. Usage: script HOST
set -u
source "$(dirname "$0")/../lib/common.sh"
HOST="${1:-1.1.1.1}"
echo "--- DNS lookup: $HOST ---"
if command -v getent >/dev/null 2>&1; then getent ahosts "$HOST" | head
else nslookup "$HOST" 2>&1 | head -n 15; fi
echo; echo "--- Ping ---"
ping -c 4 -W 2 "$HOST" || warn "Ping failed (ICMP may be blocked)."
echo; echo "--- Route trace ---"
if command -v tracepath >/dev/null 2>&1; then tracepath -m 12 "$HOST"
elif command -v traceroute >/dev/null 2>&1; then traceroute -m 12 "$HOST"
else echo "Install tracepath or traceroute for route tracing."; fi
