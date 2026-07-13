import 'package:file_picker/file_picker.dart';
import 'package:juhacar/admin_dashboard/models/bulk_product_import.dart';
import 'package:juhacar/admin_dashboard/services/product_bulk_import_folder_io.dart'
    as folder_io;

const _imageExtensions = {'png', 'jpg', 'jpeg', 'webp'};

Future<List<BulkImportImageFile>> pickImagesFromDirectory() async {
  final dirPath = await FilePicker.platform.getDirectoryPath(
    dialogTitle: 'اختر مجلد صور المنتجات',
  );
  if (dirPath == null || dirPath.trim().isEmpty) return [];
  return folder_io.listImageFilesInFolder(dirPath.trim());
}

Future<List<BulkImportImageFile>> pickMultipleImageFiles() async {
  final picked = await FilePicker.platform.pickFiles(
    type: FileType.image,
    allowMultiple: true,
    withData: true,
    dialogTitle: 'اختر صوراً متعددة (Ctrl+نقر أو Shift)',
  );
  if (picked == null || picked.files.isEmpty) return [];
  final out = <BulkImportImageFile>[];
  for (final f in picked.files) {
    final bytes = f.bytes;
    if (bytes == null || bytes.isEmpty) continue;
    final name = f.name.trim();
    if (name.isEmpty) continue;
    final dot = name.lastIndexOf('.');
    if (dot < 0) continue;
    final ext = name.substring(dot + 1).toLowerCase();
    if (!_imageExtensions.contains(ext)) continue;
    out.add(BulkImportImageFile(fileName: name, bytes: bytes));
  }
  return out;
}
