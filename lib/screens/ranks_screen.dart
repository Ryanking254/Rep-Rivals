import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../services/user_service.dart';
import '../models/user_model.dart';
import '../widgets/cosmic_background.dart';
import '../widgets/top_bar.dart';
import '../utils/rank_utils.dart';

class RanksScreen extends StatelessWidget {
  const RanksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserService>(context).currentUser;
    if (user == null) return const SizedBox();

    final nextThreshold = UserModel.getNextRankThreshold(user.rank);
    final progress = (user.elo / nextThreshold).clamp(0.0, 1.0);

    return CosmicBackground(
      child: SafeArea(
        child: Column(
          children: [
            TopBar(
              username: user.username,
              rank: user.rank,
              onlineCount: 2847,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'RANK & PROFILE',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Rank Emblem
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppTheme.accentYellow,
                          width: 3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.accentYellow.withOpacity(0.3),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          RankUtils.getEmblemPath(user.rank),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    Text(
                      user.rank.toUpperCase(),
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.accentYellow,
                        shadows: [
                          Shadow(
                            color: AppTheme.accentYellow.withOpacity(0.5),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${user.elo} ELO',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Progress to next rank
                    Text(
                      'PROGRESS TO ${UserModel.getRankFromElo(nextThreshold).toUpperCase()}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.textMuted,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 12,
                        backgroundColor: AppTheme.cardDark,
                        valueColor: const AlwaysStoppedAnimation(AppTheme.accentYellow),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${user.elo} / $nextThreshold',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textMuted,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Stats grid
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'SEASON STATS',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textMuted,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _StatCard(
                          icon: Icons.emoji_events,
                          label: 'WINS',
                          value: '${user.wins}',
                          color: AppTheme.accentYellow,
                        ),
                        const SizedBox(width: 12),
                        _StatCard(
                          icon: Icons.track_changes,
                          label: 'WIN RATE',
                          value: '${user.winRate.toStringAsFixed(0)}%',
                          color: AppTheme.onlineGreen,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _StatCard(
                          icon: Icons.local_fire_department,
                          label: 'BEST STREAK',
                          value: '${user.bestStreak}',
                          color: Colors.orange,
                        ),
                        const SizedBox(width: 12),
                        _StatCard(
                          icon: Icons.fitness_center,
                          label: 'HIGHEST REPS',
                          value: '${user.highestReps}',
                          color: Colors.lightBlueAccent,
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.history),
                        label: const Text('VIEW HISTORY'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardDark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.cardBorder),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                color: AppTheme.textMuted,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
