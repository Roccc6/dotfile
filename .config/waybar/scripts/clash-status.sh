#!/usr/bin/env bash
set -euo pipefail

if ss -ltn 2>/dev/null | grep -q ":7890 "; then
    printf '{"text":"😼  Proxy","class":"on","tooltip":"Clash Proxy: ON"}\n'
else
    printf '{"text":"󰒅  Proxy","class":"off","tooltip":"Clash Proxy: OFF"}\n'
fi
