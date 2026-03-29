#!/usr/bin/env bash

# 1. Terminate already running bar instances
killall -q polybar

# 2. Wait until the processes have been fully shut down
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

# 3. Launch Polybar
# IMPORTANT: Replace "mybar" with the actual name of your bar in your config.ini!
echo "---" | tee -a /tmp/polybar.log
polybar main 2>&1 | tee -a /tmp/polybar.log & disown

echo "Polybar launched successfully..."
