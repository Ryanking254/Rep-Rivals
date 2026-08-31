import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../services/user_service.dart';
import '../widgets/cosmic_background.dart';
import '../widgets/glow_button.dart';
import '../widgets/top_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserService>(context).currentUser;

    return CosmicBackground(
      child: SafeArea(
        child: Column(
          children: [
            TopBar(
              username: user?.username ?? 'Warrior',
              rank: user?.rank ?? 'Grappler',
              onlineCount: 2847,
            ),
            const Spacer(flex: 1),

            // Title
            const Text(
              'REP',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                height: 0.9,
              ),
            ),
            Text(
              'RIVALS',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w900,
                color: AppTheme.accentYellow,
                height: 0.9,
                shadows: [
                  Shadow(
                    color: AppTheme.accentYellow.withOpacity(0.5),
                    blurRadius: 16,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.brightPurple.withOpacity(0.5),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'PUSH-UP COMPETITION',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Character area
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppTheme.brightPurple.withOpacity(0.35),
                    Colors.transparent,
                  ],
                ),
              ),
              child: const Icon(
                Icons.fitness_center,
                size: 90,
                color: Colors.white38,
              ),
            ),

            const Spacer(flex: 1),

            // Action buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                children: [
                  GlowButton(
                    text: 'CHALLENGE FRIEND',
                    icon: Icons.people_alt_rounded,
                    onPressed: () {
                      // TODO: Navigate to challenge flow
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Challenge Friend - Coming soon')),
                      );
                    },
                    isPrimary: true,
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: GlowButton(
                          text: 'QUICK MATCH',
                          icon: Icons.bolt,
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Quick Match - Coming soon')),
                            );
                          },
                          isPrimary: false,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GlowButton(
                          text: 'PRACTICE',
                          icon: Icons.track_changes,
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Practice Mode - Coming soon')),
                            );
                          },
                          isPrimary: false,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
