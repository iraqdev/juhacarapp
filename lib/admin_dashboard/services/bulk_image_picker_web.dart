import 'dart:async';
import 'dart:typed_data';

import 'package:juhacar/admin_dashboard/models/bulk_product_import.dart';
import 'package:universal_html/html.dart' as html;

const _imageExtensions = {'png', 'jpg', 'jpeg', 'webp'};

/// اختيار مجلد كامل (Chrome / Edge — webkitdirectory).
Future<List<BulkImportImageFile>> pickImagesFromDirectory() async {
  return _openFileInput(directoryMode: true);
}

/// اختيار عدة صور دفعة واحدة (بدون مجلد).
Future<List<BulkImportImageFile>> pickMultipleImageFiles() async {
  return _openFileInput(directoryMode: false);
}

Future<List<BulkImportImageFile>> _openFileInput({
  required bool directoryMode,
}) async {
  final input = html.FileUploadInputElement()
    ..multiple = true
    ..accept = 'image/png,image/jpeg,image/jpg,image/webp,.png,.jpg,.jpeg,.webp';

  if (directoryMode) {
    input.setAttribute('webkitdirectory', '');
    input.setAttribute('directory', '');
  }

  final completer = Completer<List<BulkImportImageFile>>();
  var settled = false;

  void complete(List<BulkImportImageFile> value) {
    if (settled) return;
    settled = true;
    if (!completer.isCompleted) completer.complete(value);
  }

  input.onChange.listen((_) async {
    final list = input.files;
    if (list == null || list.isEmpty) {
      complete([]);
      return;
    }
    final out = <BulkImportImageFile>[];
    for (var i = 0; i < list.length; i++) {
      final file = list[i];
      final name = _basename(file.name);
      final ext = _extension(name);
      if (!_imageExtensions.contains(ext)) continue;
      try {
        final bytes = await _readAsBytes(file);
        if (bytes.isNotEmpty) {
          out.add(BulkImportImageFile(fileName: name, bytes: bytes));
        }
      } catch (_) {}
    }
    complete(out);
  });

  input.click();

  return completer.future;
}

Future<Uint8List> _readAsBytes(html.File file) async {
  final reader = html.FileReader();
  final done = Completer<Uint8List>();
  reader.onLoadEnd.listen((_) {
    final result = reader.result;
    if (result is ByteBuffer) {
      done.complete(Uint8List.view(result));
    } else if (result is Uint8List) {
      done.complete(result);
    } else {
      done.complete(Uint8List(0));
    }
  });
  reader.onError.listen((_) => done.complete(Uint8List(0)));
  reader.readAsArrayBuffer(file);
  return done.future;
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
