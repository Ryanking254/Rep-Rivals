import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/cosmic_background.dart';
import '../widgets/top_bar.dart';
import '../utils/rank_utils.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  // Mock data
  final List<Map<String, dynamic>> leaders = const [
    {'rank': 1, 'name': 'StarBlazerX', 'elo': 2845, 'tier': 'Colossus'},
    {'rank': 2, 'name': 'NebulaKnight', 'elo': 2512, 'tier': 'Warlord'},
    {'rank': 3, 'name': 'CosmicBrawler', 'elo': 2189, 'tier': 'Warlord'},
    {'rank': 4, 'name': 'VoidWalker_7', 'elo': 1987, 'tier': 'Titan'},
    {'rank': 5, 'name': 'GalacticUser', 'elo': 1847, 'tier': 'Titan', 'isMe': true},
    {'rank': 6, 'name': 'AstroFury', 'elo': 1720, 'tier': 'Bruiser'},
    {'rank': 7, 'name': 'PushMaster', 'elo': 1655, 'tier': 'Bruiser'},
    {'rank': 8, 'name': 'IronClaw', 'elo': 1510, 'tier': 'Enforcer'},
  ];

  @override
  Widget build(BuildContext context) {
    return CosmicBackground(
      child: SafeArea(
        child: Column(
          children: [
            const TopBar(
              username: 'VoidPusher',
              rank: 'Titan',
              onlineCount: 2847,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text(
                'TOP WARRIORS',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: leaders.length,
                itemBuilder: (context, index) {
                  final player = leaders[index];
                  final isMe = player['isMe'] == true;
                  final rank = player['rank'] as int;

                  Color medalColor = AppTheme.textMuted;
                  if (rank == 1) medalColor = const Color(0xFFFFD700);
                  if (rank == 2) medalColor = const Color(0xFFC0C0C0);
                  if (rank == 3) medalColor = const Color(0xFFCD7F32);

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: isMe
                          ? AppTheme.brightPurple.withOpacity(0.35)
                          : AppTheme.cardDark,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isMe ? AppTheme.accentYellow : AppTheme.cardBorder,
                        width: isMe ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        // Rank number / medal
                        SizedBox(
                          width: 36,
                          child: rank <= 3
                              ? Icon(Icons.emoji_events, color: medalColor, size: 28)
                              : Text(
                                  '$rank',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textMuted,
                                  ),
                                ),
                        ),
                        const SizedBox(width: 12),

                        // Placeholder emblem
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppTheme.nebulaPurple,
                            border: Border.all(color: AppTheme.cardBorder),
                          ),
                          child: const Icon(Icons.shield, size: 22, color: Colors.white54),
                        ),
                        const SizedBox(width: 12),

                        // Name + tier
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                player['name'],
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: isMe ? AppTheme.accentYellow : Colors.white,
                                ),
                              ),
                              Text(
                                player['tier'],
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // ELO
                        Row(
                          children: [
                            const Icon(Icons.diamond, size: 16, color: Colors.cyanAccent),
                            const SizedBox(width: 4),
                            Text(
                              '${player['elo']}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
