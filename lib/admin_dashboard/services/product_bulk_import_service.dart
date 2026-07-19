import 'dart:typed_data';

import 'package:csv/csv.dart';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:juhacar/admin_dashboard/models/bulk_product_import.dart';
import 'package:juhacar/admin_dashboard/services/bulk_image_picker.dart' as img_picker;
import 'package:juhacar/admin_dashboard/services/excel_checkbox_field_reader.dart';
import 'package:juhacar/admin_dashboard/services/excel_styles_sanitizer.dart';

class ProductBulkImportService {
  static const _imageExtensions = {'png', 'jpg', 'jpeg', 'webp'};

  static Future<({Uint8List bytes, String fileName})?> pickExcelFile() async {
    final picked = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx', 'xls', 'xlsm', 'csv'],
      allowMultiple: false,
      withData: true,
      dialogTitle: 'اختر ملف Excel للمنتجات',
    );
    if (picked == null || picked.files.isEmpty) return null;
    final f = picked.files.first;
    final bytes = f.bytes;
    if (bytes == null || bytes.isEmpty) return null;
    final name = f.name.trim().isNotEmpty ? f.name.trim() : 'products.xlsx';
    return (bytes: bytes, fileName: name);
  }

  static Future<List<BulkImportImageFile>> pickImageFolder() =>
      img_picker.pickImagesFromDirectory();

  static Future<List<BulkImportImageFile>> pickMultipleImages() =>
      img_picker.pickMultipleImageFiles();

  @Deprecated('Use pickImageFolder or pickMultipleImages')
  static Future<List<BulkImportImageFile>> pickImageFilesFromFolder() =>
      pickImageFolder();

  static BulkImportValidationResult validate({
    required Uint8List excelBytes,
    required String excelFileName,
    required List<BulkImportImageFile> imageFiles,
  }) {
    try {
      final rows = _parseExcel(excelBytes, excelFileName);
      if (rows.isEmpty) {
        return BulkImportValidationResult(
          isValid: false,
          rows: const [],
          missingImageSequences: const [],
          extraImageFiles: const [],
          unsupportedFiles: const [],
          imageBySequence: const {},
          errorMessage:
              'لم يُعثر على صفوف في Excel. تأكد من الأعمدة: التسلسل، اسم المادة، الرمز، البراند، فئة المنتج، شركة السيارة، السنين.',
        );
      }

      final unsupported = <String>[];
      final imageBySeq = <int, BulkImportImageFile>{};
      final extraNames = <String>[];

      for (final img in imageFiles) {
        final ext = _extension(img.fileName);
        if (ext == 'pdf') {
          unsupported.add(img.fileName);
          continue;
        }
        if (!_imageExtensions.contains(ext)) {
          unsupported.add(img.fileName);
          continue;
        }
        final seq = _sequenceFromFileName(img.fileName);
        if (seq == null) {
          extraNames.add(img.fileName);
          continue;
        }
        imageBySeq.putIfAbsent(seq, () => img);
      }

      final requiredSeqs = rows.map((r) => r.sequence).toSet();
      final missing = <int>[];
      for (final seq in requiredSeqs) {
        if (!imageBySeq.containsKey(seq)) missing.add(seq);
      }
      missing.sort();

      for (final key in imageBySeq.keys) {
        if (!requiredSeqs.contains(key)) {
          extraNames.add(imageBySeq[key]!.fileName);
        }
      }

      final duplicateSeq = <int>{};
      final seen = <int>{};
      for (final r in rows) {
        if (!seen.add(r.sequence)) duplicateSeq.add(r.sequence);
      }

      final rowFieldErrors = <String>[];
      for (final r in rows) {
        final missingFields = r.missingRequiredFields;
        if (missingFields.isNotEmpty) {
          rowFieldErrors.add(
            'تسلسل ${r.sequence}: ${missingFields.join('، ')}',
          );
        }
      }

      String? err;
      if (duplicateSeq.isNotEmpty) {
        err = 'تسلسل مكرر في Excel: ${duplicateSeq.join(', ')}';
      } else if (rowFieldErrors.isNotEmpty) {
        err = rowFieldErrors.take(6).join('\n');
        if (rowFieldErrors.length > 6) {
          err = '$err\n... و${rowFieldErrors.length - 6} صفوف أخرى';
        }
      } else if (missing.isNotEmpty) {
        err =
            'لا توجد صورة للتسلسل: ${missing.join(', ')} (اسم الملف = رقم التسلسل، مثل 5.png)';
      } else if (unsupported.isNotEmpty) {
        err =
            'ملفات غير مدعومة (PNG/JPG فقط — PDF غير مدعوم كصورة منتج): ${unsupported.take(8).join(', ')}';
      }

      final valid = err == null &&
          missing.isEmpty &&
          unsupported.isEmpty &&
          rowFieldErrors.isEmpty;

      return BulkImportValidationResult(
        isValid: valid,
        rows: rows,
        missingImageSequences: missing,
        extraImageFiles: extraNames,
        unsupportedFiles: unsupported,
        imageBySequence: imageBySeq,
        rowFieldErrors: rowFieldErrors,
        errorMessage: valid ? null : (err ?? 'فشل التحقق'),
      );
    } catch (e) {
      return BulkImportValidationResult(
        isValid: false,
        rows: const [],
        missingImageSequences: const [],
        extraImageFiles: const [],
        unsupportedFiles: const [],
        imageBySequence: const {},
        errorMessage: 'خطأ في قراءة الملف: $e',
      );
    }
  }

  static List<BulkProductRow> _parseExcel(Uint8List bytes, String fileName) {
    final lower = fileName.toLowerCase();
    if (lower.endsWith('.csv')) {
      return _parseCsv(bytes);
    }
    return _parseXlsx(bytes);
  }

  static List<BulkProductRow> _parseCsv(Uint8List bytes) {
    final text = String.fromCharCodes(bytes);
    final rows = const CsvToListConverter().convert(text, eol: '\n');
    final valueMaps = rows.map(_listToColMap).toList();
    final rawMaps = valueMaps
        .map((m) => m.map<String, dynamic>((k, v) => MapEntry(k, v)))
        .toList();
    return _rowsFromSheet(valueMaps, rawMaps);
  }

  static List<BulkProductRow> _parseXlsx(Uint8List bytes) {
    final book = Excel.decodeBytes(ExcelStylesSanitizer.sanitize(bytes));
    if (book.tables.isEmpty) return [];
    final sheet = book.tables.values.first;

    var maxCol = 0;
    for (final row in sheet.rows) {
      for (final cell in row) {
        if (cell == null) continue;
        final idx = cell.columnIndex + 1;
        if (idx > maxCol) maxCol = idx;
      }
    }
    if (maxCol == 0) return [];

    final valueMaps = <Map<String, String>>[];
    final rawMaps = <Map<String, dynamic>>[];
    for (final row in sheet.rows) {
      final values = <String, String>{};
      final raws = <String, dynamic>{};
      for (var c = 0; c < maxCol; c++) {
        final letter = _colLetterFromIndex(c);
        dynamic raw;
        if (c < row.length && row[c] != null) {
          raw = row[c]!.value;
        }
        values[letter] = _cellStr(raw);
        if (raw != null) raws[letter] = raw;
      }
      if (values.values.any((v) => v.isNotEmpty)) {
        valueMaps.add(values);
        rawMaps.add(raws);
      }
    }
    return _rowsFromSheet(valueMaps, rawMaps);
  }

  static Map<String, String> _listToColMap(List<dynamic> row) {
    final out = <String, String>{};
    for (var i = 0; i < row.length; i++) {
      final v = _cellStr(row[i]);
      if (v.isNotEmpty) out[_colLetterFromIndex(i)] = v;
    }
    return out;
  }

  static List<BulkProductRow> _rowsFromSheet(
    List<Map<String, String>> maps,
    List<Map<String, dynamic>> rawMaps,
  ) {
    if (maps.isEmpty) return [];

    var headerRowIndex = 0;
    for (var i = 0; i < maps.length && i < 12; i++) {
      final normalized = maps[i].values.map(_normHeader).toList();
      if (normalized.contains('التسلسل') ||
          normalized.contains('تسلسل') ||
          normalized.contains('sequence')) {
        headerRowIndex = i;
        break;
      }
    }

    final headerRow = maps[headerRowIndex];
    final headerByCol = <String, String>{
      for (final e in headerRow.entries) e.key: _normHeader(e.value),
    };

    String? colSeq = _findColLetter(headerByCol, [
      'التسلسل',
      'تسلسل',
      'sequence',
      'seq',
    ]);
    String? colName = _findColLetter(headerByCol, [
      'اسمالمنتج',
      'اسممنتج',
      'اسمالمادة',
      'اسممادة',
      'productname',
      'name',
      'title',
    ]);
    String? colMat = _findColLetter(headerByCol, [
      'الرمز',
      'رقمالمنتج',
      'رقمالمادة',
      'material',
      'sku',
      'كود',
      'partnumber',
    ]);
    String? colDesc =
        _findColLetter(headerByCol, ['الوصف', 'وصف', 'description', 'desc']);
    String? colListPrice =
        _findColLetter(headerByCol, ['السعر', 'سعر', 'price']);
    String? colBrand = _findColLetter(headerByCol, [
      'براندالقطعة',
      'البراند',
      'براند',
      'brand',
    ]);
    String? colOrigin =
        _findColLetter(headerByCol, ['المنشأ', 'منشأ', 'origin']);
    String? colWarranty =
        _findColLetter(headerByCol, ['الضمان', 'ضمان', 'warranty']);
    String? colCategory = _findColLetter(headerByCol, [
      'فئةالمنتج',
      'فئةالسيارة',
      'الفئة',
      'فئة',
      'category',
    ]);
    String? colCarType = _findColLetter(headerByCol, [
      'شركةالسيارة',
      'شركهالسيارة',
      'نوعالسيارة',
      'نوعسيارة',
      'cartype',
      'نوعالسياره',
    ]);
    String? colModel = _findColLetter(headerByCol, [
      'موديلالسيارة',
      'موديلسيارة',
      'الموديل',
      'موديل',
      'model',
    ]);
    String? colYears = _findColLetter(headerByCol, [
      'السنين',
      'السنوات',
      'سنوات',
      'السنة',
      'سنة',
      'years',
      'year',
    ]);

    // القالب المعتمد (12 عموداً): A–L
    colSeq ??= 'A';
    colName ??= 'B';
    colMat ??= 'C';
    colDesc ??= 'D';
    colListPrice ??= 'E';
    colBrand ??= 'F';
    colOrigin ??= 'G';
    colWarranty ??= 'H';
    colCategory ??= 'I';
    colCarType ??= 'J';
    colModel ??= 'K';
    colYears ??= 'L';

    final fixedCols = {
      colSeq,
      colName,
      colMat,
      colDesc,
      colListPrice,
      colBrand,
      colOrigin,
      colWarranty,
      colCategory,
      colCarType,
      colModel,
      colYears,
    };

    final checkboxCols = ExcelCheckboxFieldReader.detect(
      headerRow: headerRow,
      fixedCols: fixedCols,
    );

    final out = <BulkProductRow>[];
    for (var r = headerRowIndex + 1; r < maps.length; r++) {
      final row = maps[r];
      final rawRow = r < rawMaps.length ? rawMaps[r] : const <String, dynamic>{};
      if (row.isEmpty) continue;

      final seq = _parseInt(_at(row, colSeq));
      final mat = _at(row, colMat).trim();
      if (seq == null || mat.isEmpty) continue;

      var displayName = _at(row, colName).trim();
      final desc = _at(row, colDesc).trim();
      if (displayName.isEmpty) {
        displayName = desc.isNotEmpty ? desc : mat;
      }

      final listPrice = _parseNum(_at(row, colListPrice).trim());
      var model = _at(row, colModel).trim();
      var years = _at(row, colYears).trim();

      if (model.isNotEmpty && _looksLikeYearToken(model)) {
        if (years.isEmpty) years = model;
        model = '';
      }

      final checkedCategories = ExcelCheckboxFieldReader.readCheckedLabels(
        row,
        rawRow,
        checkboxCols.categories,
      );
      final checkedCarTypes = ExcelCheckboxFieldReader.readCheckedLabels(
        row,
        rawRow,
        checkboxCols.carTypes,
      );
      final checkedModels = ExcelCheckboxFieldReader.readCheckedLabels(
        row,
        rawRow,
        checkboxCols.models,
      );
      final checkedYears = ExcelCheckboxFieldReader.readCheckedLabels(
        row,
        rawRow,
        checkboxCols.years,
      );

      final category = ExcelCheckboxFieldReader.mergeCategoryText(
        textValue: _at(row, colCategory).trim(),
        checked: checkedCategories,
      );
      final carType = ExcelCheckboxFieldReader.mergeSlashText(
        textValue: _at(row, colCarType).trim(),
        checked: checkedCarTypes,
      );
      final carModel = ExcelCheckboxFieldReader.mergeSlashText(
        textValue: model,
        checked: checkedModels,
      );
      years = ExcelCheckboxFieldReader.mergeYearsText(
        textValue: years,
        checkedYears: checkedYears,
      );

      out.add(BulkProductRow(
        sequence: seq,
        displayName: displayName,
        materialNumber: mat,
        description: desc,
        listPrice: listPrice,
        brandName: _at(row, colBrand).trim(),
        category: category,
        carType: carType,
        carModelName: carModel,
        carYears: years,
        origin: _at(row, colOrigin).trim(),
        warranty: _at(row, colWarranty).trim(),
      ));
    }
    return out;
  }

  static bool _looksLikeYearToken(String value) {
    final t = value.trim();
    if (RegExp(r'^\d{4}$').hasMatch(t)) return true;
    if (RegExp(r'^\d{4}\s*-\s*\d{4}$').hasMatch(t)) return true;
    if (RegExp(r'^\d{4}(\s*,\s*\d{4})+$').hasMatch(t)) return true;
    return false;
  }

  static String? _findColLetter(
    Map<String, String> headerByCol,
    List<String> keys,
  ) {
    for (final entry in headerByCol.entries) {
      if (keys.any((k) => entry.value == _normHeader(k))) {
        return entry.key;
      }
    }
    return null;
  }

  static String _at(Map<String, String> row, String col) => row[col] ?? '';

  static String _colLetterFromIndex(int colIndex) {
    var dividend = colIndex + 1;
    var colName = '';
    while (dividend > 0) {
      final modulo = (dividend - 1) % 26;
      colName = String.fromCharCode(65 + modulo) + colName;
      dividend = (dividend - modulo) ~/ 26;
    }
    return colName;
  }

  static String _cellStr(dynamic v) {
    if (v == null) return '';
    if (v is bool) return v ? 'true' : '';
    if (v is String) return v.trim();
    if (v is int || v is double) {
      if (v is double && v == v.roundToDouble()) {
        return v.toInt().toString();
      }
      return v.toString();
    }
    return v.toString().trim();
  }

  static String _normHeader(String s) =>
      s.trim().replaceAll(' ', '').replaceAll('_', '').toLowerCase();

  static int? _parseInt(String s) {
    final t = s.replaceAll(',', '').trim();
    if (t.isEmpty) return null;
    return int.tryParse(t.split('.').first);
  }

  static num? _parseNum(String s) {
    final t = s.replaceAll(',', '').trim();
    if (t.isEmpty) return null;
    return num.tryParse(t);
  }

  static String _extension(String name) {
    final i = name.lastIndexOf('.');
    if (i < 0) return '';
    return name.substring(i + 1).toLowerCase();
  }

  static int? _sequenceFromFileName(String fileName) {
    final base = fileName.contains('.')
        ? fileName.substring(0, fileName.lastIndexOf('.'))
        : fileName;
    final trimmed = base.trim();
    final direct = int.tryParse(trimmed);
    if (direct != null) return direct;
    final m = RegExp(r'^(\d+)').firstMatch(trimmed);
    if (m != null) return int.tryParse(m.group(1)!);
    return null;
  }
}
