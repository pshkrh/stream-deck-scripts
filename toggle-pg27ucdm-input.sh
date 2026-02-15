#!/bin/zsh
M1DDC="/opt/homebrew/bin/m1ddc"
DISPLAY_ID=1

CURRENT="$($M1DDC display "$DISPLAY_ID" get input 2>/dev/null | awk '/^[0-9]+$/{v=$1} END{print v}')"

if [[ "$CURRENT" == "26" ]]; then
  NEXT=17   # USB-C -> HDMI1
else
  NEXT=26   # anything else -> USB-C
fi

exec "$M1DDC" display "$DISPLAY_ID" set input "$NEXT"

