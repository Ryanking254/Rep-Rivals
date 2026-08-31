# Rep Rivals – Cosmic Push-Up Competition

Flutter frontend for the real-time push-up battle app.

## Rank Tiers
1. Grappler  
2. Brawler  
3. Enforcer  
4. Bruiser  
5. Titan  
6. Warlord  
7. Colossus  

## Features Implemented (UI)
- Landing / Login screen (cosmic cartoon style)
- Home screen with Challenge Friend, Quick Match, Practice
- Ranks & Profile screen with ELO + progress + stats
- Live Battle screen (camera placeholder + live counts)
- Leaderboard
- Profile + Logout
- Bottom navigation: Home • Ranks • Battle • Leaderboard • Profile

## How to Run
1. Make sure Flutter is installed (`flutter doctor`)
2. `cd rep_rivals`
3. `flutter pub get`
4. `flutter run`

## Next Steps
- Replace camera placeholder with real MediaPipe / ML Kit pose detection
- Connect to backend (Node.js or FastAPI) via WebSockets
- Add your custom rank emblems into `assets/emblems/`
- Implement real matchmaking & ELO updates

## Inventory
Inventory is **not** used in this version.  
The bottom navigation follows the first reference image (Home / Ranks / Battle / Leaderboard / Profile).  
Inventory can be added later for cosmetics, boosts, or seasonal rewards if desired.

## Style
Exact cosmic cartoon style from your reference:
- Deep purple / blue space backgrounds
- Yellow glowing CTAs
- Rounded cards
- Bold game-like typography
