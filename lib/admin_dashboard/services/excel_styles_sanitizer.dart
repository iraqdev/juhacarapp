import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';

/// يصلح ملفات Excel التي تسبب خطأ حزمة excel:
/// `custom numFmtId starts at 164 but found a value of X`
/// بإزالة تعريفات numFmt ذات المعرّف أقل من 164 من styles.xml.
class ExcelStylesSanitizer {
  static Uint8List sanitize(Uint8List bytes) {
    Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(bytes, verify: false);
    } catch (_) {
      return bytes;
    }

    var changed = false;
    final out = Archive();
    for (final file in archive.files) {
      if (!file.isFile) continue;
      final name = file.name.replaceAll('\\', '/');
      final content = file.content as List<int>;
      if (name == 'xl/styles.xml' || name.endsWith('/xl/styles.xml')) {
        final xml = utf8.decode(content);
        final cleaned = xml.replaceAllMapped(
          RegExp(r'<numFmt\b[^>]*?/?>', caseSensitive: false),
          (m) {
            final tag = m.group(0)!;
            final idStr = RegExp(r'numFmtId\s*=\s*"(\d+)"', caseSensitive: false)
                .firstMatch(tag)
                ?.group(1);
            final id = int.tryParse(idStr ?? '');
            if (id != null && id < 164) {
              changed = true;
              return '';
            }
            return tag;
          },
        );
        final cleanedBytes = utf8.encode(cleaned);
        out.addFile(ArchiveFile(name, cleanedBytes.length, cleanedBytes));
      } else {
        out.addFile(ArchiveFile(name, content.length, content));
      }
    }

    if (!changed) return bytes;
    final encoded = ZipEncoder().encode(out);
    if (encoded == null || encoded.isEmpty) return bytes;
    return Uint8List.fromList(encoded);
  }
}
