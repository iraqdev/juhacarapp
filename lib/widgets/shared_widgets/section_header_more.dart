import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_theme/app_design_tokens.dart';

class SectionHeaderMore extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final String moreLabel;

  const SectionHeaderMore({
    super.key,
    required this.title,
    required this.onTap,
    this.moreLabel = 'المزيد',
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: AppDesignTokens.spaceMd),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              moreLabel,
              style: TextStyle(
                decoration: TextDecoration.underline,
                color: Theme.of(context).colorScheme.primary,
                fontSize: AppDesignTokens.textXs,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: AppDesignTokens.textXs,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
