import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

/// خلفية «القيادة اللؤلؤي»: ثلج + بقع زرقاء/بنفسجية مضبّبة تتحرك ببطء.
class PearlDriveAmbientBackground extends StatefulWidget {
  const PearlDriveAmbientBackground({super.key});

  @override
  State<PearlDriveAmbientBackground> createState() =>
      _PearlDriveAmbientBackgroundState();
}

class _PearlDriveAmbientBackgroundState extends State<PearlDriveAmbientBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final t = _controller.value;
          final ox = 10 * math.sin(t * 2 * math.pi);
          final oy = 8 * math.cos(t * 2 * math.pi * 0.73);
          final ox2 = 12 * math.cos(t * 2 * math.pi * 0.55);
          final oy2 = 14 * math.sin(t * 2 * math.pi * 0.4);

          return Stack(
            fit: StackFit.expand,
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppTheme.pearlSnow,
                      AppTheme.pearlGradientEnd,
                    ],
                  ),
                ),
              ),
              Positioned(
                top: -90 + oy,
                right: -70 + ox,
                child: IgnorePointer(
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: 72, sigmaY: 72),
                    child: Container(
                      width: 240,
                      height: 240,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppTheme.brandRed.withValues(alpha: 0.18),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: -100 + oy2,
                left: -80 + ox2,
                child: IgnorePointer(
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
                    child: Container(
                      width: 280,
                      height: 280,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppTheme.brandMaroon.withValues(alpha: 0.14),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
