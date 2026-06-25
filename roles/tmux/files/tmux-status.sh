#!/usr/bin/env bash
set -euo pipefail

host="$(hostname -s 2>/dev/null || hostname)"

ip="$(
  ip -4 route get 1.1.1.1 2>/dev/null \
  | awk '{for(i=1;i<=NF;i++) if ($i=="src") {print $(i+1); exit}}' \
  || true
)"
if [[ -z "${ip:-}" ]]; then
  ip="$(hostname -I 2>/dev/null | awk '{print $1}' || true)"
fi

load="$(awk '{print $1" "$2" "$3}' /proc/loadavg 2>/dev/null || echo '?')"

mem="$(
  awk '
    /MemTotal/ {t=$2}
    /MemAvailable/ {a=$2}
    END { if (t>0) printf "%.0f%%", (t-a)*100/t; else print "?" }
  ' /proc/meminfo 2>/dev/null
)"

upt="$(
  awk '
    {u=$1; d=int(u/86400); u%=86400; h=int(u/3600); u%=3600; m=int(u/60)}
    END { if (d>0) printf "%dd %02d:%02d", d,h,m; else printf "%02d:%02d", h,m }
  ' /proc/uptime 2>/dev/null
)"

dt="$(date '+%Y-%m-%d %H:%M')"

# Output is intentionally compact
printf "%s%s | load %s | mem %s | up %s | %s" \
  "$host" \
  "${ip:+ $ip}" \
  "$load" \
  "$mem" \
  "$upt" \
  "$dt"

