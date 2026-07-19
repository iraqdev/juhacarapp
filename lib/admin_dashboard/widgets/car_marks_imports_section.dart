import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';
import 'package:juhacar/admin_dashboard/services/car_marks_excel_import_service.dart';
import 'package:juhacar/constants/global_variables.dart';

/// نفس ترتيب شاشة المنتجات: قائمة ملفات Excel → فتح → حذف → رفع ملف جديد.
class CarMarksImportsSection extends StatefulWidget {
  final AdminDashboardProvider admin;
  const CarMarksImportsSection({super.key, required this.admin});

  @override
  State<CarMarksImportsSection> createState() => _CarMarksImportsSectionState();
}

class _CarMarksImportsSectionState extends State<CarMarksImportsSection> {
  String? _selectedImportId;
  String? _selectedFileName;
  bool _importing = false;
  String? _progressText;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.admin.loadCarMarkImports();
      widget.admin.loadCarMarks();
    });
  }

  String _formatDate(dynamic ts) {
    if (ts is Timestamp) {
      final d = ts.toDate();
      return '${d.year}/${d.month}/${d.day} ${d.hour}:${d.minute.toString().padLeft(2, '0')}';
    }
    return '';
  }

  Future<void> _uploadExcel() async {
    if (_importing) return;
    final picked = await CarMarksExcelImportService.pickExcelFile();
    if (picked == null) return;
    setState(() {
      _importing = true;
      _progressText = 'جاري قراءة الملف...';
    });
    final result = await widget.admin.importCarMarksFromExcel(
      excelBytes: picked.bytes,
      excelFileName: picked.fileName,
      onProgress: (done, total) {
        if (!mounted) return;
        setState(() => _progressText = 'رفع العلامات: $done / $total');
      },
    );
    if (!mounted) return;
    setState(() {
      _importing = false;
      _progressText = null;
    });
    final msg = result.error != null
        ? result.error!
        : 'تم استيراد ${result.imported} علامة (${result.withIcon} بأيقونة)';
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _confirmDeleteImportBatch(
    BuildContext context,
    String importId,
    String fileName,
    int markCount,
  ) async {
    final ok = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('حذف ملف Excel بالكامل'),
            content: Text(
              'هل تريد حذف الملف «$fileName» وجميع علاماته ($markCount علامة)؟\n'
              'سيتم إزالتها من اختيارات الورش والسؤال أيضاً ولا يمكن التراجع.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('إلغاء'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(context, true),
                child: const Text('حذف الكل'),
              ),
            ],
          ),
        ) ??
        false;
    if (!ok || !context.mounted) return;

    final deleted = await widget.admin.deleteCarMarkImportBatch(importId);
    if (!context.mounted) return;

    if (_selectedImportId == importId) {
      setState(() {
        _selectedImportId = null;
        _selectedFileName = null;
      });
    } else {
      setState(() {});
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم حذف الملف و$deleted علامة')),
    );
  }

  Future<void> _confirmDeleteMark(
    BuildContext context,
    String markId,
    String markName,
  ) async {
    final ok = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('تأكيد الحذف'),
            content: Text('هل تريد حذف العلامة «$markName»؟'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('إلغاء'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('حذف'),
              ),
            ],
          ),
        ) ??
        false;
    if (!ok || !context.mounted) return;
    await widget.admin.deleteCarMark(markId);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حذف العلامة')),
    );
    setState(() {});
  }

  Widget _buildImportFilesList() {
    final admin = widget.admin;
    final imports = admin.carMarkImports;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'ملفات Excel المرفوعة',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: _importing
                  ? null
                  : () {
                      admin.loadCarMarkImports();
                      admin.loadCarMarks();
                    },
              icon: const Icon(Icons.refresh),
              label: const Text('تحديث'),
            ),
            const SizedBox(width: 8),
            ElevatedButton.icon(
              onPressed: _importing ? null : _uploadExcel,
              icon: const Icon(Icons.upload_file),
              label: const Text('رفع ملف Excel'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'ورقة «نوع السيارة»: الاسم بالعربي (عمود B) + الأيقونة المدمجة. '
          'هذه العلامات تظهر للورش (متعدد) وللزبون عند السؤال (واحد).',
          style: TextStyle(fontFamily: 'Cairo', color: Colors.black54),
        ),
        if (_importing) ...[
          const SizedBox(height: 12),
          const LinearProgressIndicator(),
          const SizedBox(height: 6),
          Text(
            _progressText ?? 'جاري الاستيراد...',
            style: const TextStyle(fontFamily: 'Cairo'),
          ),
        ],
        const SizedBox(height: 12),
        Expanded(
          child: imports.isEmpty
              ? const Center(
                  child: Text(
                    'لا توجد ملفات مرفوعة بعد.\nاضغط «رفع ملف Excel» لإضافة علامات السيارات.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                )
              : ListView(
                  children: [
                    ...imports.map((doc) {
                      final m = doc.data();
                      final fileName =
                          (m['fileName'] ?? 'ملف بدون اسم').toString();
                      final count = admin.carMarksForImport(doc.id).length;
                      final uploadedAt = _formatDate(m['createdAt']);
                      return Card(
                        child: ListTile(
                          leading: const Icon(
                            Icons.table_chart,
                            color: Colors.green,
                            size: 32,
                          ),
                          title: Text(
                            fileName,
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          subtitle: Text(
                            '$count علامة${uploadedAt.isNotEmpty ? ' — $uploadedAt' : ''}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'حذف الملف وكل علاماته',
                                icon: Icon(
                                  Icons.delete_forever_outlined,
                                  color: Colors.red.shade700,
                                ),
                                onPressed: () => _confirmDeleteImportBatch(
                                  context,
                                  doc.id,
                                  fileName,
                                  count,
                                ),
                              ),
                              const Icon(Icons.chevron_left),
                            ],
                          ),
                          onTap: () => setState(() {
                            _selectedImportId = doc.id;
                            _selectedFileName = fileName;
                          }),
                        ),
                      );
                    }),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildImportMarksList() {
    final admin = widget.admin;
    final importId = _selectedImportId!;
    final fileName = _selectedFileName ?? 'العلامات';
    final rows = admin.carMarksForImport(importId);
    rows.sort((a, b) {
      final sa = a.data()['sortOrder'];
      final sb = b.data()['sortOrder'];
      if (sa is num && sb is num) return sa.compareTo(sb);
      final na = (a.data()['nameAr'] ?? '').toString();
      final nb = (b.data()['nameAr'] ?? '').toString();
      return na.compareTo(nb);
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            IconButton(
              tooltip: 'رجوع لملفات Excel',
              onPressed: () => setState(() {
                _selectedImportId = null;
                _selectedFileName = null;
              }),
              icon: const Icon(Icons.arrow_forward),
            ),
            Expanded(
              child: Text(
                fileName,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
            ),
            Text(
              '${rows.length} علامة',
              style: const TextStyle(fontFamily: 'Cairo', color: Colors.black54),
            ),
            const SizedBox(width: 8),
            IconButton(
              tooltip: 'حذف الملف بالكامل',
              icon: Icon(Icons.delete_forever_outlined, color: Colors.red.shade700),
              onPressed: () => _confirmDeleteImportBatch(
                context,
                importId,
                fileName,
                rows.length,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: rows.isEmpty
              ? const Center(child: Text('لا توجد علامات في هذا الملف'))
              : GridView.builder(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 200,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.05,
                  ),
                  itemCount: rows.length,
                  itemBuilder: (_, i) {
                    final d = rows[i];
                    final m = d.data();
                    final name =
                        (m['nameAr'] ?? m['name'] ?? '').toString().trim();
                    final nameEn = (m['nameEn'] ?? '').toString().trim();
                    final logoPath = (m['logoUrl'] ?? '').toString().trim();
                    final logoPreview = logoPath.isNotEmpty
                        ? firebaseUploadPublicUrl(logoPath)
                        : '';
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          children: [
                            Expanded(
                              child: logoPreview.isNotEmpty
                                  ? Image.network(
                                      logoPreview,
                                      fit: BoxFit.contain,
                                      errorBuilder: (_, __, ___) =>
                                          const Icon(Icons.directions_car),
                                    )
                                  : const Icon(Icons.directions_car, size: 40),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                            if (nameEn.isNotEmpty)
                              Text(
                                nameEn,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 11,
                                  color: Colors.black54,
                                ),
                              ),
                            IconButton(
                              tooltip: 'حذف العلامة',
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                                size: 18,
                              ),
                              onPressed: () =>
                                  _confirmDeleteMark(context, d.id, name),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedImportId != null) {
      return _buildImportMarksList();
    }
    return _buildImportFilesList();
  }
}
