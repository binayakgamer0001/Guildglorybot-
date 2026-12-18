#!/data/data/com.termux/files/usr/bin/bash
set -e
cd "$(dirname "$0")"
mkdir -p logs
if pgrep -f "python main3.py --web" >/dev/null 2>&1; then
  echo "TEAM BG is already running."
  exit 0
fi
termux-wake-lock 2>/dev/null || true
nohup bash ./keepalive_team_bg.sh >> logs/launcher.log 2>&1 &
echo $! > .team_bg_launcher.pid
echo "TEAM BG launcher started. Open http://127.0.0.1:20000"
