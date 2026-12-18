#!/data/data/com.termux/files/usr/bin/bash
cd "$(dirname "$0")"
if [ -f .team_bg_launcher.pid ]; then
  kill "$(cat .team_bg_launcher.pid)" 2>/dev/null || true
  rm -f .team_bg_launcher.pid
fi
pkill -f "python main3.py --web" 2>/dev/null || true
pkill -f "bash ./keepalive_team_bg.sh" 2>/dev/null || true
termux-wake-unlock 2>/dev/null || true
echo "TEAM BG stop command sent."
