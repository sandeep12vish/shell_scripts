#!/usr/bin/env bash
# Show current sessions, recent logins and failed login records where available.
set -u
source "$(dirname "$0")/../lib/common.sh"
echo "--- Current sessions ---"; who
echo; echo "--- Recent logins ---"
last -n 20 2>/dev/null || true
echo; echo "--- Failed logins (may require root) ---"
if command -v faillog >/dev/null 2>&1; then faillog -a 2>/dev/null | head -n 30
elif command -v lastb >/dev/null 2>&1; then lastb -n 20 2>/dev/null || true
else echo "faillog/lastb not available."; fi
