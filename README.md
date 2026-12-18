# TEAM BG - Guild Bot Dashboard

Ek hi dashboard. Koi login, admin, key ya credits nahi.

Hosting / web only:    python main3.py --web
Termux (menu + panel): bash setup.sh   (ya: python main3.py)
Without panel:         python main3.py --noweb

Page: /  (ya /dashboard)  ->  templates/dashboard.html (logo + music ke saath, ek self-contained file)
Env:  PORT, HOST, MAX_BOTS_PER_VISITOR (default 0 = unlimited), KEEPALIVE_URL

Features: guild ID check (naam + level), 4-bot squad start, pause/resume/restart, stop all, activity logs, music player, Telegram link.
Har browser ko ek anonymous id cookie milti hai, isliye har visitor sirf apne bots aur apne logs dekhta hai.

## Glory tracking (new)
- Har bot ka match finish hone par glory +1 us bot ke naam par count hoti hai (`glory` per bot).
- Dashboard me: "Glory given by my bots" (lifetime), "This session glory", bot table me har bot ki glory,
  aur guild card me "Bots ne diya" (us guild ke liye bots ki total glory).
- Guild ki asli glory game server se aati hai: Total glory + Weekly glory (+ honor), aur "+X since start" gain
  (jab pehli baar guild dekhi gayi tab se). Data `bot_glory.json` / `guild_glory_track.json` me save hota hai.
- Guild image: badge id se auto emblem banta hai. Asli badge image chahiye to env set karo:
  `GUILD_BADGE_URL=https://your-cdn/clan/{badge}.png` ({badge} guild ke badge id se replace hota hai).
  Image load na ho to emblem fallback dikhta hai.
