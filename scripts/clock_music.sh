#!/bin/bash

TIME=$(date +'%H:%M')

MUSIC=$(playerctl -p chromium metadata --format '{{xesam:artist}} - {{xesam:title}}' 2>/dev/null)

if [ -n "$MUSIC" ]; then
    echo "$MUSIC | $TIME"
else
    echo "$TIME"
fi
