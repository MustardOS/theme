#!/bin/sh
# shellcheck disable=SC1091,SC2105,SC2154

. /opt/muos/script/var/config.sh

RGB_CAP=$(GET_VAR "device" "led/rgb" 2>/dev/null || echo 0)
[ "${RGB_CAP:-0}" = "0" ] && return 0
"$MUOS_RGB_BIN" -b AUTO 1 45 235 194 94 235 194 94
