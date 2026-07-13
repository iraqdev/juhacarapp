import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

/// بيع وشراء السيارات — قريباً.
class CarsTradeHubScreen extends StatelessWidget {
  const CarsTradeHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pearlSnow,
      appBar: AppBar(
        title: const Text(
          'بيع وشراء السيارات',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: AppTheme.brandRed.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppTheme.brandMaroon.withValues(alpha: 0.25),
                  ),
                ),
                child: Icon(
                  Icons.directions_car_rounded,
                  size: 48,
                  color: AppTheme.brandMaroon,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'قريباً',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w900,
                  fontSize: 32,
                  color: AppTheme.brandMaroon,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'قسم بيع وشراء السيارات قيد التطوير\nسيتوفر قريباً في تطبيق جحا كار',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 15,
                  height: 1.6,
                  color: AppTheme.pearlSlate.withValues(alpha: 0.72),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
