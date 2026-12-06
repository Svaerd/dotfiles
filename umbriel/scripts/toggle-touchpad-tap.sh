#!/bin/sh
if [ "$(umbriel config get input.touchpad.tap)" = "true" ]; then
  umbriel config set input.touchpad.tap false
  notify-send "Touchpad" "Tap-to-click: OFF"
else
  umbriel config set input.touchpad.tap true
  notify-send "Touchpad" "Tap-to-click: ON"
fi
