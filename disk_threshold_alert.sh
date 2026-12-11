#!/usr/bin/env bash
# Report filesystems at or above THRESHOLD percent. Set THRESHOLD=90 to override.
set -u
source "$(dirname "$0")/../lib/common.sh"
THRESHOLD="${THRESHOLD:-80}"
is_uint "$THRESHOLD" || { error "THRESHOLD must be an integer"; exit 2; }
df -P -x tmpfs -x devtmpfs | awk -v limit="$THRESHOLD" '
NR==1 {next}
{
  used=$5; gsub(/%/,"",used)
  if (used+0 >= limit) {
    printf "ALERT: %s is %s%% full (mount: %s)\n",$1,used,$6
    found=1
  }
}
END {if (!found) print "OK: No filesystem is above threshold."}
'
