import 'package:juhacar/ramiwork/spare_store_field_values.dart';

/// أعمدة مربعات اختيار (✓ / TRUE) في رأس Excel.
class ExcelCheckboxColumns {
  final List<({String col, String label})> categories;
  final List<({String col, String label})> carTypes;
  final List<({String col, String label})> models;
  final List<({String col, String label})> years;

  const ExcelCheckboxColumns({
    this.categories = const [],
    this.carTypes = const [],
    this.models = const [],
    this.years = const [],
  });
}

class ExcelCheckboxFieldReader {
  static const _checkedTokens = {
    'true',
    '1',
    'yes',
    'y',
    'x',
    '✓',
    '✔',
    '☑',
    '√',
    'نعم',
    'صح',
    'ok',
  };

  static bool isCheckedRaw(dynamic raw, [String str = '']) {
    if (raw is bool) return raw;
    final s = str.trim().toLowerCase();
    if (s.isEmpty) return false;
    return _checkedTokens.contains(s);
  }

  static ExcelCheckboxColumns detect({
    required Map<String, String> headerRow,
    required Set<String> fixedCols,
  }) {
    final sorted = headerRow.keys.toList()
      ..sort((a, b) => _colIndex(a).compareTo(_colIndex(b)));

    final yearCols = <({String col, String label})>[];
    int? categoryAnchor;
    int? carAnchor;
    int? modelAnchor;

    for (final col in sorted) {
      if (fixedCols.contains(col)) continue;
      final label = (headerRow[col] ?? '').trim();
      if (label.isEmpty) continue;
      final norm = _normHeader(label);

      if (_isYearLabel(label)) {
        yearCols.add((col: col, label: label));
        continue;
      }
      if (_isCategoryTitle(norm)) categoryAnchor = _colIndex(col);
      if (_isCarTitle(norm)) carAnchor = _colIndex(col);
      if (_isModelTitle(norm)) modelAnchor = _colIndex(col);
    }

    final firstYearIdx =
        yearCols.isEmpty ? null : _colIndex(yearCols.first.col);
    final carStart = carAnchor ?? firstYearIdx;
    final modelStart = modelAnchor ?? firstYearIdx;
    final yearStart = firstYearIdx;

    final categoryCols = _optionColumns(
      headerRow: headerRow,
      fixedCols: fixedCols,
      afterIndex: categoryAnchor,
      beforeIndex: carStart,
    );
    final carCols = _optionColumns(
      headerRow: headerRow,
      fixedCols: fixedCols,
      afterIndex: carAnchor,
      beforeIndex: modelStart ?? yearStart,
    );
    final modelCols = _optionColumns(
      headerRow: headerRow,
      fixedCols: fixedCols,
      afterIndex: modelAnchor,
      beforeIndex: yearStart,
    );

    return ExcelCheckboxColumns(
      categories: categoryCols,
      carTypes: carCols,
      models: modelCols,
      years: yearCols,
    );
  }

  static String mergeCategoryText({
    required String textValue,
    required List<String> checked,
  }) =>
      _joinUnique(
        [...splitPlusFieldValues(textValue), ...checked],
        separator: ' + ',
      );

  static String mergeSlashText({
    required String textValue,
    required List<String> checked,
  }) =>
      _joinUnique(
        [...splitSlashFieldValues(textValue), ...checked],
        separator: '/',
      );

  static String mergeYearsText({
    required String textValue,
    required List<String> checkedYears,
  }) {
    final parts = <String>[
      ...textValue.split(RegExp(r'[,،]')),
      ...checkedYears,
    ];
    final normalized = <String>{};
    for (final p in parts) {
      final y = normSpareYear(p.trim());
      if (y.isNotEmpty) normalized.add(y);
    }
    final list = normalized.toList()..sort();
    return list.join(',');
  }

  static List<String> readCheckedLabels(
    Map<String, String> valueRow,
    Map<String, dynamic> rawRow,
    List<({String col, String label})> columns,
  ) {
    final out = <String>[];
    for (final c in columns) {
      final raw = rawRow[c.col];
      final str = valueRow[c.col] ?? '';
      if (!isCheckedRaw(raw, str)) continue;
      final label = c.label.trim();
      if (label.isNotEmpty) out.add(label);
    }
    return out;
  }

  static List<({String col, String label})> _optionColumns({
    required Map<String, String> headerRow,
    required Set<String> fixedCols,
    required int? afterIndex,
    required int? beforeIndex,
  }) {
    if (afterIndex == null) return const [];
    final out = <({String col, String label})>[];
    for (final entry in headerRow.entries) {
      final col = entry.key;
      if (fixedCols.contains(col)) continue;
      final idx = _colIndex(col);
      if (idx <= afterIndex) continue;
      if (beforeIndex != null && idx >= beforeIndex) continue;
      final label = entry.value.trim();
      if (label.isEmpty) continue;
      final norm = _normHeader(label);
      if (_isCategoryTitle(norm) || _isCarTitle(norm) || _isModelTitle(norm)) {
        continue;
      }
      if (_isYearLabel(label)) continue;
      out.add((col: col, label: label));
    }
    out.sort((a, b) => _colIndex(a.col).compareTo(_colIndex(b.col)));
    return out;
  }

  static bool _isYearLabel(String label) {
    if (!RegExp(r'^\d{4}$').hasMatch(label)) return false;
    final y = int.tryParse(label);
    return y != null && y >= 1970 && y <= 2040;
  }

  static bool _isCategoryTitle(String norm) =>
      norm.contains('فئة') && norm.contains('منتج');

  static bool _isCarTitle(String norm) =>
      norm.contains('شركة') && norm.contains('سيار');

  static bool _isModelTitle(String norm) =>
      norm.contains('موديل') && norm.contains('سيار');

  static String _joinUnique(List<String> parts, {required String separator}) {
    final seen = <String>{};
    final out = <String>[];
    for (final p in parts) {
      final t = p.trim();
      if (t.isEmpty) continue;
      final key = normSpareFieldKey(t);
      if (seen.add(key)) out.add(t);
    }
    return out.join(separator);
  }

  static String _normHeader(String s) =>
      s.trim().replaceAll(' ', '').replaceAll('_', '').toLowerCase();

  static int _colIndex(String letter) {
    var result = 0;
    for (var i = 0; i < letter.length; i++) {
      result = result * 26 + (letter.codeUnitAt(i) - 64);
    }
    return result;
  }
}
