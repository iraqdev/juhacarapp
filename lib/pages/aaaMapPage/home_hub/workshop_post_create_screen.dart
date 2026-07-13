import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/models/workshop_post_item.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/workshop_posts_repository.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

/// نشر منشور للورشة: نص و/أو صورة (يظهر في شاشة الورش).
class WorkshopPostCreateScreen extends StatefulWidget {
  const WorkshopPostCreateScreen({
    super.key,
    required this.workshopId,
    required this.workshopName,
    required this.workshopOwnerName,
    required this.workshopImagePath,
    this.editingPost,
  });

  final String workshopId;
  final String workshopName;
  final String workshopOwnerName;
  final String workshopImagePath;
  /// عند التعديل: المنشور الحالي.
  final WorkshopPostItem? editingPost;

  bool get isEditMode => editingPost != null;

  @override
  State<WorkshopPostCreateScreen> createState() =>
      _WorkshopPostCreateScreenState();
}

class _WorkshopPostCreateScreenState extends State<WorkshopPostCreateScreen> {
  final _textCtrl = TextEditingController();
  final _repo = WorkshopPostsRepository();
  final _imagePicker = ImagePicker();
  String? _postImagePath;
  Uint8List? _pickedImageBytes;
  String? _pickedMime;
  String? _pickedOriginalName;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final post = widget.editingPost;
    if (post != null) {
      _textCtrl.text = post.description;
      if (post.postImagePath.trim().isNotEmpty) {
        _postImagePath = post.postImagePath.trim();
      }
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _recoverLostImage();
    });
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  Future<void> _recoverLostImage() async {
    try {
      final response = await _imagePicker.retrieveLostData();
      if (!mounted || response.isEmpty || response.file == null) return;
      final file = response.file!;
      final bytes = await file.readAsBytes();
      if (bytes.isEmpty || !mounted) return;
      final mime =
          lookupMimeType(file.name, headerBytes: bytes) ?? 'image/jpeg';
      setState(() {
        _pickedImageBytes = bytes;
        _pickedMime = mime;
        _pickedOriginalName = file.name;
        _postImagePath = null;
      });
    } catch (_) {}
  }

  Future<String> _uploadImage({
    required Uint8List bytes,
    required String mime,
    required String originalName,
  }) async {
    try {
      final ext = pathF.extension(originalName).trim().isNotEmpty
          ? pathF.extension(originalName).trim()
          : '.jpg';
      final filename = '${const Uuid().v4()}$ext';
      final storagePath = 'uploads/workshops/posts/$filename';
      final ref = FirebaseStorage.instance.ref().child(storagePath);
      await ref.putData(bytes, SettableMetadata(contentType: mime));
      return storagePath;
    } catch (_) {
      return '';
    }
  }

  Future<void> _pickImage() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('من المعرض', textDirection: TextDirection.rtl),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('من الكاميرا', textDirection: TextDirection.rtl),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
          ],
        ),
      ),
    );
    if (source == null || !mounted) return;

    final granted = source == ImageSource.camera
        ? await PermissionHelper.requestMediaPermissions(context)
        : await PermissionHelper.requestPhotosPermission(context);
    if (!granted || !mounted) {
      showSnackBar(context, 'يلزم السماح بالوصول للصور');
      return;
    }

    try {
      final picked = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1920,
      );
      if (picked == null || !mounted) return;
      final bytes = await picked.readAsBytes();
      if (bytes.isEmpty) return;
      final mime =
          lookupMimeType(picked.name, headerBytes: bytes) ?? 'image/jpeg';
      if (!mounted) return;
      setState(() {
        _pickedImageBytes = bytes;
        _pickedMime = mime;
        _pickedOriginalName = picked.name;
        _postImagePath = null;
      });
    } catch (_) {
      if (mounted) showSnackBar(context, 'تعذر اختيار الصورة');
    }
  }

  Future<void> _submit() async {
    final text = _textCtrl.text.trim();
    var image = (_postImagePath ?? '').trim();
    if (text.isEmpty && image.isEmpty && _pickedImageBytes == null) {
      showSnackBar(context, 'أضف نصاً أو صورة على الأقل');
      return;
    }
    if (_saving) return;
    setState(() => _saving = true);

    try {
      if (_pickedImageBytes != null) {
        final uploaded = await _uploadImage(
          bytes: _pickedImageBytes!,
          mime: _pickedMime ?? 'image/jpeg',
          originalName: _pickedOriginalName ?? 'post.jpg',
        );
        if (uploaded.isEmpty) {
          if (mounted) showSnackBar(context, 'فشل رفع الصورة');
          return;
        }
        image = uploaded;
      }

      if (widget.isEditMode) {
        await _repo.updatePost(
          postId: widget.editingPost!.id,
          description: text,
          postImagePath: image,
        );
        if (!mounted) return;
        showSnackBar(context, 'تم تحديث المنشور');
      } else {
        final auth = Provider.of<MyUsersApp_Provider>(context, listen: false);
        await _repo.createPost(
          workshopId: widget.workshopId,
          workshopName: widget.workshopName,
          workshopOwnerId: auth.userApp.id.toString(),
          workshopOwnerName: widget.workshopOwnerName,
          workshopImagePath: widget.workshopImagePath,
          description: text,
          postImagePath: image,
        );
        if (!mounted) return;
        showSnackBar(context, 'تم نشر المنشور');
      }
      Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) showSnackBar(context, 'تعذر نشر المنشور');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasLocalPreview = _pickedImageBytes != null;
    final hasRemotePreview =
        !hasLocalPreview && (_postImagePath ?? '').isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEditMode ? 'تعديل المنشور' : 'نشر منشور للورشة',
          style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.workshopName.isEmpty ? 'ورشتك' : widget.workshopName,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w900,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _textCtrl,
              maxLines: 6,
              textDirection: TextDirection.rtl,
              decoration: const InputDecoration(
                labelText: 'نص المنشور',
                hintText: 'اكتب ما تريد مشاركته مع الزبائن...',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _saving ? null : _pickImage,
              icon: const Icon(Icons.add_photo_alternate_outlined),
              label: Text(
                hasLocalPreview || hasRemotePreview
                    ? 'تغيير الصورة'
                    : 'إضافة صورة (اختياري)',
                style: const TextStyle(fontFamily: 'Cairo'),
              ),
            ),
            if (hasLocalPreview) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(
                  _pickedImageBytes!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              TextButton(
                onPressed: _saving
                    ? null
                    : () => setState(() {
                          _pickedImageBytes = null;
                          _pickedMime = null;
                          _pickedOriginalName = null;
                        }),
                child: const Text(
                  'إزالة الصورة',
                  style: TextStyle(fontFamily: 'Cairo'),
                ),
              ),
            ] else if (hasRemotePreview) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  firebaseUploadPublicUrl(_postImagePath!),
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox(
                    height: 200,
                    child: Center(child: Icon(Icons.broken_image_outlined)),
                  ),
                ),
              ),
              TextButton(
                onPressed: _saving
                    ? null
                    : () => setState(() => _postImagePath = null),
                child: const Text(
                  'إزالة الصورة',
                  style: TextStyle(fontFamily: 'Cairo'),
                ),
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _saving ? null : _submit,
                child: _saving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        widget.isEditMode ? 'حفظ التعديل' : 'نشر',
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
