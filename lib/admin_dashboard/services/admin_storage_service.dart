import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:uuid/uuid.dart';

class _CompressArgs {
  final Uint8List bytes;
  final int maxWidth;
  final int quality;
  const _CompressArgs(this.bytes, this.maxWidth, this.quality);
}

/// JPG/بعض أجهزة فك الترميز تجعل الشفافية سوداء — نثبت دائماً على أبيض.
img.Image _flattenOnWhite(img.Image source) {
  final flat = img.Image(
    width: source.width,
    height: source.height,
    numChannels: 3,
  );
  img.fill(flat, color: img.ColorRgb8(255, 255, 255));
  img.compositeImage(flat, source);
  return flat;
}

Uint8List _compressIsolate(_CompressArgs args) {
  final decoded = img.decodeImage(args.bytes);
  if (decoded == null) return args.bytes;

  img.Image output = _flattenOnWhite(decoded);
  if (output.width > args.maxWidth) {
    output = img.copyResize(output, width: args.maxWidth);
  }
  return Uint8List.fromList(img.encodeJpg(output, quality: args.quality));
}

Uint8List _logoPngIsolate(_CompressArgs args) {
  final decoded = img.decodeImage(args.bytes);
  if (decoded == null) return args.bytes;

  img.Image output = _flattenOnWhite(decoded);
  if (output.width > args.maxWidth) {
    output = img.copyResize(output, width: args.maxWidth);
  }
  return Uint8List.fromList(img.encodePng(output));
}

class AdminStorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final Uuid _uuid = const Uuid();

  static const int _maxPickBytes = 12 * 1024 * 1024;

  Future<String?> pickCompressAndUploadImage({
    required String folder,
    int maxWidth = 1400,
    int quality = 78,
  }) async {
    final picked = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: true,
    );
    if (picked == null || picked.files.isEmpty) return null;

    final bytes = picked.files.first.bytes;
    if (bytes == null || bytes.isEmpty) return null;
    if (bytes.length > _maxPickBytes) {
      throw StateError(
        'حجم الصورة كبير جداً (الحد الأقصى 12 ميغابايت). اختر صورة أصغر.',
      );
    }

    // على الويب: فك ترميز غير متزامن حتى لا يتجمد المتصفح.
    final compressed = await _compressBytes(
      bytes,
      maxWidth: maxWidth,
      quality: quality,
    );
    final fileName = '${_uuid.v4()}.jpg';
    final path = '$folder/$fileName';

    final ref = _storage.ref().child(path);
    await ref.putData(
      compressed,
      SettableMetadata(contentType: 'image/jpeg'),
    );

    return path;
  }

  Future<String> compressAndUploadImageBytes(
    Uint8List original, {
    required String folder,
    int maxWidth = 1400,
    int quality = 78,
  }) async {
    final compressed = await _compressBytes(
      original,
      maxWidth: maxWidth,
      quality: quality,
    );
    final fileName = '${_uuid.v4()}.jpg';
    final path = '$folder/$fileName';
    final ref = _storage.ref().child(path);
    await ref.putData(
      compressed,
      SettableMetadata(contentType: 'image/jpeg'),
    );
    return path;
  }

  /// شعارات العلامات: خلفية بيضاء + PNG (بدون سَواد الشفافية عند تحويل JPG).
  Future<String> compressAndUploadLogoBytes(
    Uint8List original, {
    required String folder,
    int maxWidth = 512,
  }) async {
    final prepared = kIsWeb
        ? _logoPngIsolate(_CompressArgs(original, maxWidth, 100))
        : await compute(
            _logoPngIsolate,
            _CompressArgs(original, maxWidth, 100),
          );
    final fileName = '${_uuid.v4()}.png';
    final path = '$folder/$fileName';
    final ref = _storage.ref().child(path);
    await ref.putData(
      prepared,
      SettableMetadata(contentType: 'image/png'),
    );
    return path;
  }

  Future<List<String>> pickCompressAndUploadImages({
    required String folder,
    int maxWidth = 1400,
    int quality = 78,
    int maxFiles = 3,
  }) async {
    final picked = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: true,
      withData: true,
    );
    if (picked == null || picked.files.isEmpty) return [];

    final files = picked.files.take(maxFiles).toList();
    final List<String> paths = [];
    for (final f in files) {
      final bytes = f.bytes;
      if (bytes == null || bytes.isEmpty) continue;
      if (bytes.length > _maxPickBytes) continue;
      final compressed = await _compressBytes(
        bytes,
        maxWidth: maxWidth,
        quality: quality,
      );
      final fileName = '${_uuid.v4()}.jpg';
      final path = '$folder/$fileName';
      final ref = _storage.ref().child(path);
      await ref.putData(
        compressed,
        SettableMetadata(contentType: 'image/jpeg'),
      );
      paths.add(path);
    }
    return paths;
  }

  Future<Uint8List> _compressBytes(
    Uint8List original, {
    required int maxWidth,
    required int quality,
  }) async {
    if (kIsWeb) {
      return _compressWebAsync(
        original,
        maxWidth: maxWidth,
        quality: quality,
      );
    }
    return compute(
      _compressIsolate,
      _CompressArgs(original, maxWidth, quality),
    );
  }

  /// ضغط غير حاجز على الويب باستخدام فك ترميز الصور في المتصفح.
  Future<Uint8List> _compressWebAsync(
    Uint8List original, {
    required int maxWidth,
    required int quality,
  }) async {
    try {
      final codec = await ui.instantiateImageCodec(
        original,
        targetWidth: maxWidth,
      );
      final frame = await codec.getNextFrame();
      final uiImage = frame.image;
      try {
        final pngData =
            await uiImage.toByteData(format: ui.ImageByteFormat.png);
        if (pngData == null) return original;
        final pngBytes = pngData.buffer.asUint8List();
        final decoded = img.decodeImage(pngBytes);
        if (decoded == null) return original;
        final flat = _flattenOnWhite(decoded);
        return Uint8List.fromList(img.encodeJpg(flat, quality: quality));
      } finally {
        uiImage.dispose();
      }
    } catch (_) {
      return compute(
        _compressIsolate,
        _CompressArgs(original, maxWidth, quality),
      );
    }
  }
}
