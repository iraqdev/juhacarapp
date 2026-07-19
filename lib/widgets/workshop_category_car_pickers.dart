import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';

/// اختيار الفئات (شيبس) وعلامات السيارات (قائمة منبثقة بدون وميض).
/// - الزبون: علامة واحدة
/// - الورشة: عدة علامات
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
    this.carTypesSectionTitle = 'علامات السيارات',
    this.allowMultipleCarTypes = true,
  });

  final List<SpareCategoryItem> categories;
  final List<SpareCarTypeItem> carTypes;
  final Set<String> selectedCategoryIds;
  final Set<String> selectedCarTypeIds;
  final ValueChanged<String> onCategoryToggle;
  final ValueChanged<String> onCarTypeToggle;
  final bool categoriesLoading;
  final bool carTypesLoading;
  final String carTypesSectionTitle;
  /// true للورشة (عدة ماركات)، false للزبون (ماركة واحدة فقط).
  final bool allowMultipleCarTypes;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle('الفئات', required: true),
        const SizedBox(height: 8),
        if (categoriesLoading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: CircularProgressIndicator(),
            ),
          )
        else if (categories.isEmpty)
          const _EmptyHint(
            'لا توجد فئات في التطبيق حالياً. أضفها من لوحة التحكم.',
          )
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
        _sectionTitle(carTypesSectionTitle, required: true),
        const SizedBox(height: 8),
        if (carTypesLoading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: CircularProgressIndicator(),
            ),
          )
        else if (carTypes.isEmpty)
          const _EmptyHint(
            'لا توجد علامات سيارات حالياً. ارفعها من الداش: علامات السيارات.',
          )
        else
          _CarMarksField(
            carTypes: carTypes,
            selectedIds: selectedCarTypeIds,
            allowMultiple: allowMultipleCarTypes,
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
                _LogoThumb(url: item.imageUrl!),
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

class _CarMarksField extends StatelessWidget {
  const _CarMarksField({
    required this.carTypes,
    required this.selectedIds,
    required this.allowMultiple,
    required this.onToggle,
  });

  final List<SpareCarTypeItem> carTypes;
  final Set<String> selectedIds;
  final bool allowMultiple;
  final ValueChanged<String> onToggle;

  String _summary() {
    if (selectedIds.isEmpty) return '';
    final selected = carTypes.where((c) => selectedIds.contains(c.id)).toList();
    if (selected.isEmpty) return '';
    if (!allowMultiple) return selected.first.name;
    if (selected.length <= 2) {
      return selected.map((e) => e.name).join('، ');
    }
    return '${selected.first.name}، ${selected[1].name} (+${selected.length - 2})';
  }

  Future<void> _openSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return _CarMarksPickerSheet(
          carTypes: carTypes,
          initialSelected: selectedIds,
          allowMultiple: allowMultiple,
          onToggle: onToggle,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final summary = _summary();
    SpareCarTypeItem? firstSelected;
    for (final c in carTypes) {
      if (selectedIds.contains(c.id)) {
        firstSelected = c;
        break;
      }
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openSheet(context),
        borderRadius: BorderRadius.circular(4),
        child: InputDecorator(
          isEmpty: summary.isEmpty,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            suffixIcon: Icon(Icons.arrow_drop_down),
          ),
          child: Row(
            children: [
              if (firstSelected != null) ...[
                _LogoThumb(url: (firstSelected.logoUrl ?? '').trim()),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Text(
                  summary.isEmpty
                      ? (allowMultiple
                          ? 'اضغط لاختيار العلامات'
                          : 'اضغط لاختيار العلامة')
                      : summary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 15,
                    color: summary.isEmpty ? Colors.black45 : Colors.black87,
                  ),
                ),
              ),
              if (allowMultiple && selectedIds.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Text(
                    '${selectedIds.length}',
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w800,
                      color: Colors.black54,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CarMarksPickerSheet extends StatefulWidget {
  const _CarMarksPickerSheet({
    required this.carTypes,
    required this.initialSelected,
    required this.allowMultiple,
    required this.onToggle,
  });

  final List<SpareCarTypeItem> carTypes;
  final Set<String> initialSelected;
  final bool allowMultiple;
  final ValueChanged<String> onToggle;

  @override
  State<_CarMarksPickerSheet> createState() => _CarMarksPickerSheetState();
}

class _CarMarksPickerSheetState extends State<_CarMarksPickerSheet> {
  late Set<String> _selected;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _selected = Set<String>.from(widget.initialSelected);
  }

  List<SpareCarTypeItem> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return widget.carTypes;
    return widget.carTypes.where((c) {
      final ar = c.name.toLowerCase();
      return ar.contains(q);
    }).toList();
  }

  void _onTapItem(SpareCarTypeItem item) {
    if (widget.allowMultiple) {
      setState(() {
        if (_selected.contains(item.id)) {
          _selected.remove(item.id);
        } else {
          _selected.add(item.id);
        }
      });
      widget.onToggle(item.id);
      return;
    }

    // اختيار واحد: حدّث الأب ثم أغلق مباشرة.
    if (_selected.contains(item.id)) {
      Navigator.of(context).pop();
      return;
    }
    setState(() => _selected = {item.id});
    widget.onToggle(item.id);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 0.75;
    final filtered = _filtered;

    return SafeArea(
      child: SizedBox(
        height: height,
        child: Column(
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  if (widget.allowMultiple)
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'تم',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  Expanded(
                    child: Text(
                      widget.allowMultiple
                          ? 'اختر علامات السيارات'
                          : 'اختر علامة السيارة',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                onChanged: (v) => setState(() => _query = v),
                textDirection: TextDirection.rtl,
                decoration: const InputDecoration(
                  hintText: 'بحث عن علامة...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
            if (widget.allowMultiple)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'المحدد: ${_selected.length}',
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      color: Colors.black54,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(
                      child: Text(
                        'لا توجد نتائج',
                        style: TextStyle(fontFamily: 'Cairo'),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filtered.length,
                      itemExtent: 56,
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        final checked = _selected.contains(item.id);
                        return ListTile(
                          dense: true,
                          onTap: () => _onTapItem(item),
                          leading: widget.allowMultiple
                              ? Checkbox(
                                  value: checked,
                                  onChanged: (_) => _onTapItem(item),
                                )
                              : Icon(
                                  checked
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_off,
                                  color: checked
                                      ? Theme.of(context).colorScheme.primary
                                      : Colors.black38,
                                ),
                          title: Text(
                            item.name,
                            style: const TextStyle(fontFamily: 'Cairo'),
                          ),
                          trailing: _LogoThumb(
                            url: (item.logoUrl ?? '').trim(),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogoThumb extends StatelessWidget {
  const _LogoThumb({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    final resolved = url.trim().isEmpty ? '' : firebaseUploadPublicUrl(url);
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.black12),
      ),
      clipBehavior: Clip.antiAlias,
      child: resolved.isEmpty
          ? const Icon(Icons.directions_car, size: 16, color: Colors.black45)
          : Image.network(
              resolved,
              fit: BoxFit.contain,
              gaplessPlayback: true,
              filterQuality: FilterQuality.low,
              cacheWidth: 56,
              cacheHeight: 56,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.directions_car,
                size: 16,
                color: Colors.black45,
              ),
            ),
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
