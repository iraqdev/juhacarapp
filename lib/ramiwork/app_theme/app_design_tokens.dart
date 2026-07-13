import 'package:flutter/material.dart';

class AppDesignTokens {
  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusLg = 20;

  static const double spaceXs = 8;
  static const double spaceSm = 12;
  static const double spaceMd = 16;
  static const double spaceLg = 24;
  static const double spaceXl = 32;

  static const EdgeInsets pagePadding = EdgeInsets.symmetric(horizontal: 24);

  // Typography scale
  static const double textXs = 12;
  static const double textSm = 14;
  static const double textMd = 16;
  static const double textLg = 18;

  // Shared icon scale
  static const double iconSm = 18;
  static const double iconMd = 22;
  static const double iconLg = 28;

  static BoxDecoration glassSurface(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return BoxDecoration(
      color: Colors.white.withValues(alpha: 0.78),
      borderRadius: BorderRadius.circular(radiusLg),
      border: Border.all(
        color: c.primary.withValues(alpha: 0.14),
      ),
      boxShadow: [
        BoxShadow(
          color: c.shadow.withValues(alpha: 0.35),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}
