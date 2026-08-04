/// zenvyro_footer.dart
///
/// "Powered by Zenvyro Labs" footer widget used on Splash, Login, and
/// Dashboard screens.  Non-removable — part of brand compliance.

library;

import 'package:flutter/material.dart';

class ZenvyroFooter extends StatelessWidget {
  const ZenvyroFooter({super.key, this.color});

  /// Override the text colour (defaults to [onSurfaceVariant]).
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = color ?? theme.colorScheme.onSurfaceVariant;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.bolt_rounded, size: 14, color: textColor.withValues(alpha: 0.7)),
        const SizedBox(width: 4),
        Text(
          'Powered by Zenvyro Labs',
          style: theme.textTheme.labelSmall?.copyWith(
            color: textColor.withValues(alpha: 0.7),
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}
