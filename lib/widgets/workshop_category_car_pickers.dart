import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';

/// اختيار متعدد للفئات وأنواع السيارات من بيانات الداش الحية.
class WorkshopCategoryCarPickers extends StatelessWidget {
  const WorkshopCategoryCarPickers({
    super.key,
    required this.categories,
    required this.carTypes,
    required this.selectedCategoryIds,
    required this.selectedCarTypeIds,
    required this.onCategoryToggle,
    required this.onCarTypeToggle,
    this.categoriesLoading = false,
    this.carTypesLoading = false,
  });

  final List<SpareCategoryItem> categories;
  final List<SpareCarTypeItem> carTypes;
  final Set<String> selectedCategoryIds;
  final Set<String> selectedCarTypeIds;
  final ValueChanged<String> onCategoryToggle;
  final ValueChanged<String> onCarTypeToggle;
  final bool categoriesLoading;
  final bool carTypesLoading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle('الفئات', required: true),
        const SizedBox(height: 8),
        if (categoriesLoading)
          const Center(child: Padding(
            padding: EdgeInsets.all(12),
            child: CircularProgressIndicator(),
          ))
        else if (categories.isEmpty)
          const _EmptyHint('لا توجد فئات في التطبيق حالياً. أضفها من لوحة التحكم.')
        else
          _chipGrid(
            items: categories
                .map(
                  (c) => _PickerChipData(
                    id: c.id,
                    label: c.name,
                    imageUrl: c.imageUrl,
                  ),
                )
                .toList(),
            selectedIds: selectedCategoryIds,
            onToggle: onCategoryToggle,
          ),
        const SizedBox(height: 20),
        _sectionTitle('أنواع السيارات', required: true),
        const SizedBox(height: 8),
        if (carTypesLoading)
          const Center(child: Padding(
            padding: EdgeInsets.all(12),
            child: CircularProgressIndicator(),
          ))
        else if (carTypes.isEmpty)
          const _EmptyHint('لا توجد أنواع سيارات في التطبيق حالياً. أضفها من لوحة التحكم.')
        else
          _chipGrid(
            items: carTypes
                .map(
                  (c) => _PickerChipData(
                    id: c.id,
                    label: c.name,
                    imageUrl: c.logoUrl,
                  ),
                )
                .toList(),
            selectedIds: selectedCarTypeIds,
            onToggle: onCarTypeToggle,
          ),
      ],
    );
  }

  Widget _sectionTitle(String text, {required bool required}) {
    return Align(
      alignment: Alignment.centerRight,
      child: RichText(
        textDirection: TextDirection.rtl,
        text: TextSpan(
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
          children: [
            TextSpan(text: text),
            if (required)
              const TextSpan(
                text: ' *',
                style: TextStyle(color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }

  Widget _chipGrid({
    required List<_PickerChipData> items,
    required Set<String> selectedIds,
    required ValueChanged<String> onToggle,
  }) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.end,
      textDirection: TextDirection.rtl,
      children: items.map((item) {
        final selected = selectedIds.contains(item.id);
        return FilterChip(
          selected: selected,
          showCheckmark: true,
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if ((item.imageUrl ?? '').isNotEmpty) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.network(
                    firebaseUploadPublicUrl(item.imageUrl!),
                    width: 22,
                    height: 22,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ),
                const SizedBox(width: 6),
              ],
              Text(
                item.label,
                style: const TextStyle(fontFamily: 'Cairo'),
              ),
            ],
          ),
          onSelected: (_) => onToggle(item.id),
        );
      }).toList(),
    );
  }
}

class _PickerChipData {
  final String id;
  final String label;
  final String? imageUrl;
  const _PickerChipData({
    required this.id,
    required this.label,
    this.imageUrl,
  });
}

class _EmptyHint extends StatelessWidget {
  final String text;
  const _EmptyHint(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Text(
        text,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,
        style: const TextStyle(fontFamily: 'Cairo', color: Colors.black87),
      ),
    );
  }
}
