import 'package:file_picker/file_picker.dart';
import 'package:juhacar/admin_dashboard/models/bulk_product_import.dart';

const _imageExtensions = {'png', 'jpg', 'jpeg', 'webp'};

Future<List<BulkImportImageFile>> pickImagesFromDirectory() async {
  return pickMultipleImageFiles();
}

Future<List<BulkImportImageFile>> pickMultipleImageFiles() async {
  final picked = await FilePicker.platform.pickFiles(
    type: FileType.image,
    allowMultiple: true,
    withData: true,
    dialogTitle: 'اختر صور المنتجات',
  );
  return _fromPlatformFiles(picked);
}

List<BulkImportImageFile> _fromPlatformFiles(FilePickerResult? picked) {
  if (picked == null || picked.files.isEmpty) return [];
  final out = <BulkImportImageFile>[];
  for (final f in picked.files) {
    final bytes = f.bytes;
    if (bytes == null || bytes.isEmpty) continue;
    final name = f.name.trim();
    if (name.isEmpty) continue;
    final ext = _extension(name);
    if (!_imageExtensions.contains(ext)) continue;
    out.add(BulkImportImageFile(fileName: _basename(name), bytes: bytes));
  }
  return out;
}

String _extension(String name) {
  final i = name.lastIndexOf('.');
  if (i < 0) return '';
  return name.substring(i + 1).toLowerCase();
}

String _basename(String name) {
  final n = name.replaceAll('\\', '/');
  if (n.contains('/')) return n.split('/').last;
  return n;
}
