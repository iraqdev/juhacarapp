import 'dart:typed_data';

/// صف منتج من ملف Excel (القالب المعتمد: 12 عموداً).
class BulkProductRow {
  final int sequence;
  final String displayName;
  final String materialNumber;
  final String description;
  final num? listPrice;
  final String brandName;
  /// فئات متعددة مفصولة بـ `+` مثل: ادوات صدر وبريك + ادوات محرك وكير
  final String category;
  /// شركات سيارات متعددة بـ `/` مثل: هيونداي/كيا
  final String carType;
  /// موديلات متعددة بـ `/` مثل: النترا/اكسنت
  final String carModelName;
  /// سنوات مفصولة بفاصلة مثل: 2015,2016,2017
  final String carYears;
  final String origin;
  final String warranty;

  const BulkProductRow({
    required this.sequence,
    required this.displayName,
    required this.materialNumber,
    required this.description,
    required this.listPrice,
    required this.brandName,
    required this.category,
    required this.carType,
    required this.carModelName,
    required this.carYears,
    this.origin = '',
    this.warranty = '',
  });

  num? get salePrice => listPrice;

  List<String> get yearsList {
    final raw = carYears.trim();
    if (raw.isEmpty) return const [];
    return raw
        .split(RegExp(r'[,،]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  String get carModelYearLabel {
    final years = carYears.trim();
    final model = carModelName.trim();
    if (model.isNotEmpty && years.isNotEmpty) return '$model - $years';
    if (years.isNotEmpty) return years;
    return model;
  }

  List<String> get missingRequiredFields {
    final missing = <String>[];
    if (materialNumber.trim().isEmpty) missing.add('الرمز/رقم المنتج');
    if (brandName.trim().isEmpty) missing.add('البراند');
    if (category.trim().isEmpty) missing.add('فئة المنتج');
    if (carYears.trim().isEmpty) missing.add('السنين');
    return missing;
  }
}

class BulkImportImageFile {
  final String fileName;
  final Uint8List bytes;

  const BulkImportImageFile({
    required this.fileName,
    required this.bytes,
  });
}

class BulkImportValidationResult {
  final bool isValid;
  final List<BulkProductRow> rows;
  final List<int> missingImageSequences;
  final List<String> extraImageFiles;
  final List<String> unsupportedFiles;
  final String? errorMessage;
  final Map<int, BulkImportImageFile> imageBySequence;
  final List<String> rowFieldErrors;

  const BulkImportValidationResult({
    required this.isValid,
    required this.rows,
    required this.missingImageSequences,
    required this.extraImageFiles,
    required this.unsupportedFiles,
    required this.imageBySequence,
    this.rowFieldErrors = const [],
    this.errorMessage,
  });

  int get productCount => rows.length;
  int get imageCount => imageBySequence.length;
}

class BulkImportUploadResult {
  final int successCount;
  final int failedCount;
  final List<String> errors;

  const BulkImportUploadResult({
    required this.successCount,
    required this.failedCount,
    required this.errors,
  });
}
