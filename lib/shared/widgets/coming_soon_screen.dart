/// coming_soon_screen.dart
///
/// Placeholder scaffold shown for every unbuilt feature tab.
/// Replaced screen-by-screen as phases progress.

library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({
    super.key,
    required this.featureName,
    this.icon = Icons.construction_rounded,
    this.phase = 0,
  });

  final String featureName;
  final IconData icon;

  /// The phase in which this feature will be built.
  final int phase;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: cs.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 48, color: cs.primary),
              )
                  .animate()
                  .scale(duration: 600.ms, curve: Curves.elasticOut),

              const SizedBox(height: 24),

              // Feature name
              Text(
                featureName,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              )
                  .animate(delay: 200.ms)
                  .fadeIn()
                  .slideY(begin: 0.2, end: 0),

              const SizedBox(height: 12),

              // Coming soon label
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: cs.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  phase > 0 ? 'Coming in Phase $phase' : 'Coming Soon',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: cs.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
                  .animate(delay: 400.ms)
                  .fadeIn()
                  .slideY(begin: 0.2, end: 0),

              const SizedBox(height: 16),

              Text(
                'This module is actively being developed.\n'
                'Check back after the next build.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              )
                  .animate(delay: 500.ms)
                  .fadeIn(),
            ],
          ),
        ),
      ),
    );
  }
}
