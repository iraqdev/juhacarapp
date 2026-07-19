import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:juhacar/admin_dashboard/services/excel_styles_sanitizer.dart';

class CarMarkExcelRow {
  final String nameAr;
  final String nameEn;
  final Uint8List? iconBytes;
  final String? iconExt;

  const CarMarkExcelRow({
    required this.nameAr,
    required this.nameEn,
    this.iconBytes,
    this.iconExt,
  });
}

/// يقرأ ورقة «نوع السيارة» من ملف البراندات:
/// العمود B = الاسم بالعربي، العمود D = الإنجليزي، والصورة المدمجة بنفس الصف.
class CarMarksExcelImportService {
  static const preferredSheetNames = ['نوع السيارة', 'علامات السيارات'];

  static Future<({Uint8List bytes, String fileName})?> pickExcelFile() async {
    final picked = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx', 'xlsm'],
      allowMultiple: false,
      withData: true,
      dialogTitle: 'اختر ملف علامات السيارات',
    );
    if (picked == null || picked.files.isEmpty) return null;
    final f = picked.files.first;
    final bytes = f.bytes;
    if (bytes == null || bytes.isEmpty) return null;
    final name = f.name.trim().isNotEmpty ? f.name.trim() : 'car_marks.xlsx';
    return (bytes: bytes, fileName: name);
  }

  static List<CarMarkExcelRow> parse(Uint8List excelBytes) {
    final archive = ZipDecoder().decodeBytes(excelBytes, verify: false);
    final imageByRow = _extractEmbeddedImagesByRow(archive);
    final safeBytes = ExcelStylesSanitizer.sanitize(excelBytes);
    final excel = Excel.decodeBytes(safeBytes);

    Sheet? sheet;
    for (final preferred in preferredSheetNames) {
      if (excel.tables.containsKey(preferred)) {
        sheet = excel.tables[preferred];
        break;
      }
    }
    sheet ??= excel.tables.values.isEmpty ? null : excel.tables.values.first;
    if (sheet == null) return const [];

    final out = <CarMarkExcelRow>[];
    final seen = <String>{};
    for (var r = 0; r < sheet.maxRows; r++) {
      final row = sheet.rows[r];
      String cell(int col) {
        if (col < 0 || col >= row.length) return '';
        final v = row[col]?.value;
        if (v == null) return '';
        return v.toString().trim();
      }

      final nameAr = cell(1); // B
      final nameEn = cell(3); // D
      if (nameAr.isEmpty) continue;
      final key = nameAr.toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
      if (!seen.add(key)) continue;

      final img = imageByRow[r];
      out.add(CarMarkExcelRow(
        nameAr: nameAr,
        nameEn: nameEn,
        iconBytes: img?.bytes,
        iconExt: img?.ext,
      ));
    }
    return out;
  }

  static Map<int, ({Uint8List bytes, String ext})> _extractEmbeddedImagesByRow(
    Archive archive,
  ) {
    final files = <String, ArchiveFile>{};
    for (final f in archive.files) {
      if (!f.isFile) continue;
      files[f.name.replaceAll('\\', '/')] = f;
    }

    // sheet name -> sheet xml path via workbook
    final workbookFile = files['xl/workbook.xml'];
    if (workbookFile == null) return {};
    final workbookXml = utf8.decode(workbookFile.content as List<int>);
    final sheetPathByName = <String, String>{};
    final sheetTagMatches = RegExp(
      r'<sheet\b([^>]*)/?>',
      caseSensitive: false,
    ).allMatches(workbookXml);
    final workbookRels = files['xl/_rels/workbook.xml.rels'];
    final ridToTarget = <String, String>{};
    if (workbookRels != null) {
      final relXml = utf8.decode(workbookRels.content as List<int>);
      for (final m in RegExp(
        r'Id="(rId\d+)"[^>]*Target="([^"]+)"',
        caseSensitive: false,
      ).allMatches(relXml)) {
        ridToTarget[m.group(1)!] = m.group(2)!;
      }
      // Target may appear before Id
      for (final m in RegExp(
        r'Target="([^"]+)"[^>]*Id="(rId\d+)"',
        caseSensitive: false,
      ).allMatches(relXml)) {
        ridToTarget.putIfAbsent(m.group(2)!, () => m.group(1)!);
      }
    }
    for (final m in sheetTagMatches) {
      final attrs = m.group(1) ?? '';
      final name = RegExp(r'\bname="([^"]+)"', caseSensitive: false)
          .firstMatch(attrs)
          ?.group(1);
      final rid = RegExp(r'\br:id="([^"]+)"', caseSensitive: false)
          .firstMatch(attrs)
          ?.group(1);
      if (name == null || rid == null) continue;
      var target = ridToTarget[rid] ?? '';
      if (target.isEmpty) continue;
      if (!target.startsWith('xl/')) {
        target = 'xl/${target.replaceFirst(RegExp(r'^/'), '')}';
      }
      sheetPathByName[name] = target;
    }

    String? sheetPath;
    for (final preferred in preferredSheetNames) {
      if (sheetPathByName.containsKey(preferred)) {
        sheetPath = sheetPathByName[preferred];
        break;
      }
    }
    sheetPath ??= sheetPathByName.values.isEmpty
        ? null
        : sheetPathByName.values.first;
    if (sheetPath == null) return {};

    final sheetFile = files[sheetPath];
    if (sheetFile == null) return {};
    final sheetXml = utf8.decode(sheetFile.content as List<int>);
    final drawingRidMatch = RegExp(
      r'<drawing[^>]*r:id="([^"]+)"',
      caseSensitive: false,
    ).firstMatch(sheetXml);
    if (drawingRidMatch == null) return {};
    final drawingRid = drawingRidMatch.group(1)!;

    final sheetDir = sheetPath.substring(0, sheetPath.lastIndexOf('/') + 1);
    final sheetNameOnly = sheetPath.substring(sheetPath.lastIndexOf('/') + 1);
    final sheetRelsPath = '${sheetDir}_rels/$sheetNameOnly.rels';
    final sheetRels = files[sheetRelsPath];
    if (sheetRels == null) return {};
    final sheetRelsXml = utf8.decode(sheetRels.content as List<int>);
    final drawingTargetMatch = RegExp(
      'Id="$drawingRid"[^>]*Target="([^"]+)"',
      caseSensitive: false,
    ).firstMatch(sheetRelsXml);
    if (drawingTargetMatch == null) return {};
    var drawingTarget = drawingTargetMatch.group(1)!;
    // resolve relative path from worksheets/
    drawingTarget = _resolveZipPath(sheetDir, drawingTarget);
    final drawingFile = files[drawingTarget];
    if (drawingFile == null) return {};
    final drawingXml = utf8.decode(drawingFile.content as List<int>);

    final drawingDir =
        drawingTarget.substring(0, drawingTarget.lastIndexOf('/') + 1);
    final drawingName =
        drawingTarget.substring(drawingTarget.lastIndexOf('/') + 1);
    final drawingRelsPath = '${drawingDir}_rels/$drawingName.rels';
    final drawingRels = files[drawingRelsPath];
    final mediaRidToPath = <String, String>{};
    if (drawingRels != null) {
      final relXml = utf8.decode(drawingRels.content as List<int>);
      for (final m in RegExp(
        r'Id="(rId\d+)"[^>]*Target="([^"]+)"',
        caseSensitive: false,
      ).allMatches(relXml)) {
        mediaRidToPath[m.group(1)!] =
            _resolveZipPath(drawingDir, m.group(2)!);
      }
    }

    final out = <int, ({Uint8List bytes, String ext})>{};
    final anchors = RegExp(
      r'<xdr:(?:twoCellAnchor|oneCellAnchor)[\s\S]*?</xdr:(?:twoCellAnchor|oneCellAnchor)>',
      caseSensitive: false,
    ).allMatches(drawingXml);

    for (final anchor in anchors) {
      final block = anchor.group(0)!;
      final rowMatch = RegExp(
        r'<xdr:from>[\s\S]*?<xdr:row>(\d+)</xdr:row>',
        caseSensitive: false,
      ).firstMatch(block);
      final blipMatch = RegExp(
        r'r:embed="(rId\d+)"',
        caseSensitive: false,
      ).firstMatch(block);
      if (rowMatch == null || blipMatch == null) continue;
      final row0 = int.tryParse(rowMatch.group(1) ?? '');
      final rid = blipMatch.group(1);
      if (row0 == null || rid == null) continue;
      final mediaPath = mediaRidToPath[rid];
      if (mediaPath == null) continue;
      final mediaFile = files[mediaPath];
      if (mediaFile == null) continue;
      final bytes = Uint8List.fromList(mediaFile.content as List<int>);
      if (bytes.isEmpty) continue;
      final ext = mediaPath.contains('.')
          ? mediaPath.split('.').last.toLowerCase()
          : 'png';
      out[row0] = (bytes: bytes, ext: ext);
    }
    return out;
  }

  static String _resolveZipPath(String baseDir, String target) {
    var t = target.replaceAll('\\', '/');
    if (t.startsWith('/')) t = t.substring(1);
    if (t.startsWith('xl/')) return t;
    // from xl/worksheets/ or xl/drawings/
    final parts = <String>[];
    for (final p in (baseDir + t).split('/')) {
      if (p.isEmpty || p == '.') continue;
      if (p == '..') {
        if (parts.isNotEmpty) parts.removeLast();
      } else {
        parts.add(p);
      }
    }
    return parts.join('/');
  }
}
