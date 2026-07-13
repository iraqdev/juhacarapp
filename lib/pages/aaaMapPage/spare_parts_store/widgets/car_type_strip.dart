import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class CarTypeStrip extends StatelessWidget {
  final List<SpareCarTypeItem> carTypes;
  final String? selectedCarType;
  final ValueChanged<SpareCarTypeItem> onSelect;

  const CarTypeStrip({
    super.key,
    required this.carTypes,
    required this.selectedCarType,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: carTypes.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final item = carTypes[i];
          final selected = selectedCarType == item.name;
          return ChoiceChip(
            selected: selected,
            label: Text(
              item.name,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : AppTheme.pearlSlate,
              ),
            ),
            avatar: CircleAvatar(
              radius: 10,
              backgroundColor: selected
                  ? Colors.white.withValues(alpha: 0.22)
                  : AppTheme.pearlBlue50,
              backgroundImage: (item.logoUrl ?? '').isNotEmpty
                  ? NetworkImage(item.logoUrl!)
                  : null,
              child: (item.logoUrl ?? '').isEmpty
                  ? Icon(
                      Icons.directions_car_filled,
                      size: 13,
                      color: selected
                          ? Colors.white
                          : AppTheme.pearlElectricBlue,
                    )
                  : null,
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
