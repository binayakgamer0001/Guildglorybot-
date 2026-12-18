#!/data/data/com.termux/files/usr/bin/bash
cd "$(dirname "$0")"
mkdir -p logs
while true; do
  echo "[$(date)] Starting TEAM BG bot/dashboard..."
  python main3.py --web >> logs/bot.log 2>&1
  code=$?
  echo "[$(date)] Process exited ($code); retrying in 8 seconds..." >> logs/bot.log
  sleep 8
done
