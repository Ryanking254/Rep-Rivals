import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CosmicBackground extends StatelessWidget {
  final Widget child;

  const CosmicBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0B0B2B),
            Color(0xFF1A0A3E),
            Color(0xFF0D0620),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Subtle star field using positioned dots
          ...List.generate(30, (index) {
            final random = index * 37;
            return Positioned(
              left: (random * 13) % MediaQuery.of(context).size.width,
              top: (random * 17) % MediaQuery.of(context).size.height,
              child: Container(
                width: (index % 3) + 1.0,
                height: (index % 3) + 1.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.3 + (index % 5) * 0.1),
                ),
              ),
            );
          }),
          child,
        ],
      ),
    );
  }
}
