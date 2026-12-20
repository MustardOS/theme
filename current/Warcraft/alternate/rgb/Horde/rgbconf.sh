#!/bin/sh

. /opt/muos/script/var/config.sh

[ "$(GET_VAR "device" "led/rgb")" -eq 0 ] && return 0
"$MUOS_RGB_BIN" -b AUTO 1 96 255 58 36 255 58 36
