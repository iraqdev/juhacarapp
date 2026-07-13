/// قيم متعددة مفصولة بـ `/` مثل: النترا/سيراتو أو هيونداي/كيا
List<String> splitSlashFieldValues(String raw) {
  final text = raw.trim();
  if (text.isEmpty) return const [];
  return text
      .split('/')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();
}

/// فئات متعددة مفصولة بـ `+` مثل: ادوات صدر وبريك + ادوات محرك وكير
List<String> splitPlusFieldValues(String raw) {
  final text = raw.trim();
  if (text.isEmpty) return const [];
  return text
      .split('+')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();
}

@Deprecated('Use splitSlashFieldValues')
List<String> splitMultiFieldValues(String raw) => splitSlashFieldValues(raw);

String normSpareFieldKey(String value) =>
    value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

String normSpareYear(String value) {
  var y = value.trim();
  if (y.endsWith('.0')) {
    y = y.substring(0, y.length - 2);
  }
  return y;
}

/// يطابق قيمة مخزّنة (قد تحتوي `/`) مع فلتر واحد من الواجهة.
bool spareMultiFieldMatches(String? filter, String storedValue) {
  if (filter == null || filter.trim().isEmpty) return true;
  final want = normSpareFieldKey(filter);
  if (want.isEmpty) return true;

  final storedParts = splitSlashFieldValues(storedValue);
  if (storedParts.isEmpty) {
    return normSpareFieldKey(storedValue) == want;
  }
  return storedParts.any((part) => normSpareFieldKey(part) == want);
}

/// فئة منتج واحدة في الفلتر مقابل حقل قد يحتوي عدة فئات بـ `+`.
bool spareCategoryFieldMatches(String? filter, String storedValue) {
  if (filter == null || filter.trim().isEmpty) return true;
  final want = normSpareFieldKey(filter);
  if (want.isEmpty) return true;

  final storedParts = splitPlusFieldValues(storedValue);
  if (storedParts.isEmpty) {
    return normSpareFieldKey(storedValue) == want;
  }
  return storedParts.any((part) => normSpareFieldKey(part) == want);
}

/// سنوات متعددة مفصولة بفاصلة عربية/إنجليزية: 2015,2016,2017
List<String> splitYearFieldValues(String raw) {
  final text = raw.trim();
  if (text.isEmpty) return const [];
  return text
      .split(RegExp(r'[,،]'))
      .map((e) => normSpareYear(e.trim()))
      .where((e) => e.isNotEmpty)
      .toList();
}

/// سنة واحدة من الواجهة مقابل حقل قد يحتوي قائمة سنوات مفصولة بفاصلة.
bool spareMultiYearMatches(String? filter, String storedValue) {
  if (filter == null || filter.trim().isEmpty) return true;
  final want = normSpareYear(filter);
  if (want.isEmpty) return true;

  final storedParts = storedValue
      .split(RegExp(r'[,،]'))
      .map((e) => normSpareYear(e.trim()))
      .where((e) => e.isNotEmpty)
      .toList();
  if (storedParts.isEmpty) {
    return normSpareYear(storedValue) == want;
  }
  return storedParts.any((part) => part == want);
}
