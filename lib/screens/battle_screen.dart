import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BattleScreen extends StatefulWidget {
  const BattleScreen({super.key});

  @override
  State<BattleScreen> createState() => _BattleScreenState();
}

class _BattleScreenState extends State<BattleScreen> {
  // ===== MOCK DATA (replace later with real values) =====
  int myCount = 27;
  int opponentCount = 19;
  int secondsLeft = 42;
  String opponentName = 'VoidRider';
  String myName = 'YOU';
  bool isWinning = true;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background
          Image.asset(
            'assets/images/live_match_bg.png',
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),

          // Dynamic Content
          SafeArea(
            child: Column(
              children: [
                // ===== TOP BAR =====
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Timer
                      Text(
                        '0:${secondsLeft.toString().padLeft(2, '0')}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // Opponent Name
                      Text(
                        opponentName.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(width: 55), // space for LIVE badge
                    ],
                  ),
                ),

                const Spacer(flex: 6),

                // ===== BIG CENTER COUNT =====
                Text(
                  '$myCount',
                  style: TextStyle(
                    fontSize: 88,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: AppTheme.accentYellow.withOpacity(0.8),
                        blurRadius: 25,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'PUSH-UPS',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    letterSpacing: 3,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const Spacer(flex: 5),

                // ===== SCORES (YOU vs Opponent) =====
                // These should sit inside the empty purple frames
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 36),
                  child: Row(
                    children: [
                      // YOU
                      Expanded(
                        child: Column(
                          children: [
                            const Text(
                              'YOU',
                              style: TextStyle(
                                color: AppTheme.accentYellow,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '$myCount',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 75), // space for VS

                      // Opponent
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              opponentName.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '$opponentCount',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 26),

                // ===== STATUS TEXT (on the yellow banner) =====
                Text(
                  isWinning ? 'YOU ARE WINNING' : 'KEEP PUSHING!',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.1,
                  ),
                ),

                const SizedBox(height: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}