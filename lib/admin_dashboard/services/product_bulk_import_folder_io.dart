import 'dart:io';
import 'dart:typed_data';

import 'package:juhacar/admin_dashboard/models/bulk_product_import.dart';

const _allowed = {'png', 'jpg', 'jpeg', 'webp'};

Future<List<BulkImportImageFile>> listImageFilesInFolder(String dirPath) async {
  final dir = Directory(dirPath);
  if (!await dir.exists()) return [];

  final result = <BulkImportImageFile>[];
  await for (final entity in dir.list(followLinks: false)) {
    if (entity is! File) continue;
    final name = entity.uri.pathSegments.isNotEmpty
        ? entity.uri.pathSegments.last
        : entity.path.split(Platform.pathSeparator).last;
    if (name.isEmpty) continue;
    final dot = name.lastIndexOf('.');
    if (dot < 0) continue;
    final ext = name.substring(dot + 1).toLowerCase();
    if (!_allowed.contains(ext)) continue;
    final bytes = await entity.readAsBytes();
    if (bytes.isEmpty) continue;
    result.add(BulkImportImageFile(fileName: name, bytes: Uint8List.fromList(bytes)));
  }
  return result;
}
