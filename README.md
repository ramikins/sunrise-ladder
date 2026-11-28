# The Sunrise Ladder: live Match Control

Live courts, lines, leaderboard and Summit champions for Sunrise Pickleball Crew's ladder open play. It runs on GitHub Pages with the same Supabase project as PYS Open and Sunrise Anniversary.

## Pages
| Address | Who | What |
|---|---|---|
| `#/` Live | Players' phones | Courts, the 4 lines, "find your name", Summit streaks |
| `#/leaderboard` | Everyone | Wins, losses, best Summit streak |
| `#/champions` | Everyone | Champion photo wall (today only) |
| `#/tv` | TV / projector | Big-screen view, updates live |
| `#/control` Host | You and helpers (sign-in) | Check-in, record winners, fix results, players, photos, settings |

Add `?demo` to the address (e.g. `…/sunrise-ladder/?demo#/control`) for practice mode, saved only in that browser. Practice mode also runs automatically until `config.js` has your keys. In practice mode the Settings tab has **Add 40 sample players** and **Finish all games randomly**, so you can try a whole session.

## One-time setup (about 10 minutes)
1. **GitHub:** create a public repo named `sunrise-ladder` and upload every file from this folder, flat (no folders), like your other sites. Then go to Settings → Pages → Deploy from branch → `main` / root. The site will be at `https://ramslupera.github.io/sunrise-ladder/`.
2. **Supabase:** open the same project → SQL Editor → paste `setup.sql` → Run. The "destructive operation" warning comes only from the `drop policy if exists` lines and is safe.
3. **Keys:** open `config.js` in your Sunrise Anniversary repo and copy its Supabase URL and anon key into this repo's `config.js` (GitHub → `config.js` → pencil icon → paste → Commit).
4. **Sign-in:** the same official emails as PYS Open can run the ladder (they're listed in `pys_is_official()`). To use "Email me a sign-in link", add `https://ramslupera.github.io/sunrise-ladder/` under Supabase → Authentication → URL Configuration → Redirect URLs.

## How the ladder runs
- **Check-in:** type a name and press Enter. On **Auto**, he goes to the level (Challenger, Contender or Elite) where he'll get on court soonest, and Levels 1 to 3 stay balanced. Pick a level instead if you know he belongs higher. The Summit can't be a starting level.
- **Courts:** when a court frees up, the 4 players who have waited longest are called, from whichever level that is. A Challenger game can run on Court 5, and the players keep their true level. Courts 7 and 8 serve The Summit first and help out only when fewer than 4 people are waiting for The Summit.
- **Partners:** the 4 are split into two pairs that avoid repeat partners.
- **Results:** tap **Won** next to the winning team. The points box is optional. Winners join the next level's line, losers the level below, and the next 4 are called straight away.
- **Mistakes:** go to **Results** → **Swap winner**, **Edit score** or **Void**. Wins, levels, streaks and champions recalculate immediately.
- **No-show:** on the court card, use **No-show? Replace…**. The next player at that level comes in, and the no-show is set to resting.
- **Breaks and leaving:** in **Players**, use **Rest** / **Back in line** (he goes to the back of his line) or **Check out**. His results stay on the leaderboard.
- **Summit prize:** a player who wins *N straight games on The Summit* (default 5) becomes a champion, up to the number of prizes (default 4). Every screen shows a celebration. Take his photo, then upload it under **Champions**.
- **Settings:** change the streak target, number of prizes, each court's home level, automatic calling, and whether Summit games stay on Summit courts. **Start a new session** clears the day (players, games and photos) and keeps your settings.
- **Downloads:** standings and all games as CSV, which opens in Excel or Google Sheets.

Several helpers can record results at the same time. Each save checks that nobody else saved first, and if someone did, it reloads and redoes the change automatically.

## Files
`index.html`, `style.css`, `config.js`, `engine.js` (ladder rules), `app.js` (screens and saving), `logo.js`, `icon.svg`, `favicon.png`, `apple-touch-icon.png`, `icon-512.png`, `crew-logo.png`, `setup.sql`.
