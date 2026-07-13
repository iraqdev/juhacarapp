import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/models/bulk_product_import.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';
import 'package:juhacar/admin_dashboard/services/product_bulk_import_service.dart';

Future<void> showProductBulkImportDialog(
  BuildContext context,
  AdminDashboardProvider admin,
) async {
  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => _ProductBulkImportDialog(admin: admin),
  );
}

class _ProductBulkImportDialog extends StatefulWidget {
  final AdminDashboardProvider admin;
  const _ProductBulkImportDialog({required this.admin});

  @override
  State<_ProductBulkImportDialog> createState() => _ProductBulkImportDialogState();
}

class _ProductBulkImportDialogState extends State<_ProductBulkImportDialog> {
  Uint8List? _excelBytes;
  String? _excelFileName;
  List<BulkImportImageFile> _images = [];
  BulkImportValidationResult? _validation;
  bool _checking = false;
  bool _uploading = false;
  int _uploadDone = 0;
  int _uploadTotal = 0;
  String? _statusMessage;

  Future<void> _pickExcel() async {
    final picked = await ProductBulkImportService.pickExcelFile();
    if (picked == null) return;
    setState(() {
      _excelBytes = picked.bytes;
      _excelFileName = picked.fileName;
      _validation = null;
      _statusMessage = null;
    });
  }

  void _applyImages(List<BulkImportImageFile> files, {required bool replace}) {
    if (files.isEmpty) return;
    setState(() {
      if (replace) {
        _images = files;
      } else {
        final byName = {for (final f in _images) f.fileName: f};
        for (final f in files) {
          byName[f.fileName] = f;
        }
        _images = byName.values.toList();
      }
      _validation = null;
      _statusMessage = null;
    });
  }

  Future<void> _pickImageFolder() async {
    final files = await ProductBulkImportService.pickImageFolder();
    _applyImages(files, replace: true);
  }

  Future<void> _pickMultipleImages() async {
    final files = await ProductBulkImportService.pickMultipleImages();
    _applyImages(files, replace: _images.isEmpty);
  }

  Future<void> _runCheck() async {
    if (_excelBytes == null || _excelFileName == null) {
      setState(() => _statusMessage = 'اختر ملف Excel أولاً');
      return;
    }
    if (_images.isEmpty) {
      setState(() => _statusMessage = 'اختر مجلد الصور أو الصور');
      return;
    }

    setState(() {
      _checking = true;
      _validation = null;
      _statusMessage = null;
    });

    await Future<void>.delayed(Duration.zero);
    final result = widget.admin.validateBulkProductImport(
      excelBytes: _excelBytes!,
      excelFileName: _excelFileName!,
      imageFiles: _images,
    );

    if (!mounted) return;
    setState(() {
      _checking = false;
      _validation = result;
      if (result.isValid) {
        _statusMessage =
            'Excel مطابق للصور (${result.productCount} منتج). الحقول تُؤخذ من الملف. عند الرفع تُضاف الفئات/السنوات الجديدة تلقائياً إن لم تكن موجودة.';
      } else {
        _statusMessage = result.errorMessage ?? 'فشل التحقق';
      }
    });
  }

  Future<void> _runUpload() async {
    final v = _validation;
    if (v == null || !v.isValid) return;

    setState(() {
      _uploading = true;
      _uploadDone = 0;
      _uploadTotal = v.productCount;
      _statusMessage = 'جاري إعداد القوائم والرفع...';
    });

    final result = await widget.admin.uploadValidatedBulkProducts(
      validation: v,
      excelFileName: _excelFileName!,
      onProgress: (current, total) {
        if (!mounted) return;
        setState(() {
          _uploadDone = current;
          _uploadTotal = total;
        });
      },
    );

    if (!mounted) return;
    setState(() {
      _uploading = false;
      _statusMessage =
          'تم الرفع: ${result.successCount} نجح، ${result.failedCount} فشل';
    });

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'اكتمل الرفع — نجح ${result.successCount} من ${v.productCount}',
          ),
        ),
      );
      if (result.failedCount == 0) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final v = _validation;

    return AlertDialog(
      title: const Text('رفع مجموعة منتجات'),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'قالب Excel المعتمد (12 عمود — الصف الأول):\n'
                'A التسلسل | B اسم المادة | C الرمز | D الوصف | E السعر | F البراند | '
                'G المنشأ | H الضمان | I فئة المنتج | J شركة السيارة | K موديل السيارة | L السنين\n'
                '• التسلسل = اسم الصورة (مثل 12.png)\n'
                '• فئات متعددة بـ + أو مربعات ✓ تحت عناوين الفئات\n'
                '• شركات/موديلات متعددة بـ / أو مربعات ✓\n'
                '• السنين: نص 2015,2016 أو مربعات ✓ تحت أعمدة 2000..2026',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _checking || _uploading ? null : _pickExcel,
                icon: const Icon(Icons.table_chart_outlined),
                label: Text(
                  _excelFileName == null
                      ? 'اختر ملف Excel'
                      : 'Excel: $_excelFileName',
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _checking || _uploading ? null : _pickImageFolder,
                icon: const Icon(Icons.folder_outlined),
                label: Text(
                  _images.isEmpty
                      ? '١ — اختر مجلد الصور (كامل)'
                      : 'مجلد الصور: ${_images.length} ملف',
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _checking || _uploading ? null : _pickMultipleImages,
                icon: const Icon(Icons.photo_library_outlined),
                label: const Text('٢ — أو اختر صوراً متعددة (Ctrl+تحديد)'),
              ),
              if (_images.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    'تم تحميل ${_images.length} صورة',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue.shade800,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              if (_checking)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 8),
                      Text('جاري فحص المطابقة...'),
                    ],
                  ),
                ),
              if (_statusMessage != null && !_checking)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    _statusMessage!,
                    style: TextStyle(
                      color: (v?.isValid ?? false)
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              if (v != null && !v.isValid) ...[
                if (v.missingImageSequences.isNotEmpty)
                  Text(
                    'تسلسلات بلا صورة: ${v.missingImageSequences.join(', ')}',
                    style: const TextStyle(fontSize: 12),
                  ),
                if (v.rowFieldErrors.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    v.rowFieldErrors.take(8).join('\n'),
                    style: const TextStyle(fontSize: 12, color: Colors.red),
                  ),
                ],
              ],
              if (_uploading) ...[
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: _uploadTotal > 0 ? _uploadDone / _uploadTotal : null,
                ),
                const SizedBox(height: 6),
                Text('رفع $_uploadDone / $_uploadTotal'),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _uploading ? null : () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        if (v?.isValid != true)
          ElevatedButton(
            onPressed: (_checking || _uploading) ? null : _runCheck,
            child: const Text('فحص المطابقة'),
          ),
        if (v?.isValid == true)
          ElevatedButton(
            onPressed: _uploading ? null : _runUpload,
            child: const Text('ارفع الآن'),
          ),
      ],
    );
  }
}
