import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class CarModelYearStrip extends StatelessWidget {
  final List<SpareCarModelYearItem> items;
  final String? selectedValue;
  final ValueChanged<SpareCarModelYearItem> onSelect;
  final bool showModelName;

  const CarModelYearStrip({
    super.key,
    required this.items,
    required this.selectedValue,
    required this.onSelect,
    this.showModelName = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          final value = showModelName ? item.modelName : item.yearLabel;
          final selected = selectedValue == value;
          return ChoiceChip(
            selected: selected,
            label: Text(
              value,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : AppTheme.pearlSlate,
              ),
            ),
            selectedColor: AppTheme.pearlElectricBlue,
            backgroundColor: AppTheme.pearlSurfaceMuted,
            onSelected: (_) => onSelect(item),
          );
        },
      ),
    );
  }
}
