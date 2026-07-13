import 'package:flutter/material.dart';

/// مؤشرات سلايد المنتجات — نقاط عند العدد القليل، وعداد نصي عند الكثرة.
class SpareStoreSliderIndicators extends StatelessWidget {
  final int count;
  final int index;
  final Color activeColor;

  /// أقصى عدد نقاط قبل التحويل لعداد نصي (تجنّب overflow).
  static const int maxDots = 10;

  const SpareStoreSliderIndicators({
    super.key,
    required this.count,
    required this.index,
    required this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    if (count <= 1) return const SizedBox.shrink();

    if (count > maxDots) {
      return Text(
        '${index + 1} من $count',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: activeColor.withValues(alpha: 0.88),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 12 : 7,
          height: 7,
          decoration: BoxDecoration(
            color: active ? activeColor : Colors.grey.shade400,
            borderRadius: BorderRadius.circular(12),
          ),
        );
      }),
    );
  }
}
