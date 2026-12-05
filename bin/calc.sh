#!/usr/bin/env bash
CHOICE=$(fuzzel -d -l 0) || exit
[[ -z "$CHOICE" ]] && exit
RESULT=$(bc <<< "scale=10; $CHOICE" 2>/dev/null)
[[ -n "$RESULT" ]] && notify-send "$RESULT"
