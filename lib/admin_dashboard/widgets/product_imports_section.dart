import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';
import 'package:juhacar/admin_dashboard/widgets/product_bulk_import_dialog.dart';
import 'package:juhacar/admin_dashboard/widgets/product_edit_dialog.dart';

class ProductImportsSection extends StatefulWidget {
  final AdminDashboardProvider admin;
  const ProductImportsSection({super.key, required this.admin});

  @override
  State<ProductImportsSection> createState() => _ProductImportsSectionState();
}

class _ProductImportsSectionState extends State<ProductImportsSection> {
  String? _selectedImportId;
  String? _selectedFileName;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.admin.loadProductImports();
      widget.admin.loadProducts();
    });
  }

  String _formatDate(dynamic ts) {
    if (ts is Timestamp) {
      final d = ts.toDate();
      return '${d.year}/${d.month}/${d.day} ${d.hour}:${d.minute.toString().padLeft(2, '0')}';
    }
    return '';
  }

  Future<void> _confirmDeleteProduct(
    BuildContext context,
    String productId,
    String productName,
  ) async {
    final ok = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('تأكيد الحذف'),
            content: Text('هل تريد حذف المنتج «$productName»؟'),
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
    await widget.admin.deleteProduct(productId);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حذف المنتج')),
    );
    setState(() {});
  }

  Future<void> _confirmDeleteImportBatch(
    BuildContext context,
    String importId,
    String fileName,
    int productCount,
  ) async {
    final ok = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('حذف ملف Excel بالكامل'),
            content: Text(
              'هل تريد حذف الملف «$fileName» وجميع منتجاته ($productCount منتج)؟\n'
              'سيتم إزالتها من التطبيق أيضاً ولا يمكن التراجع.',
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

    final deleted = await widget.admin.deleteProductImportBatch(importId);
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
      SnackBar(content: Text('تم حذف الملف و$deleted منتج')),
    );
  }

  Widget _buildImportFilesList() {
    final admin = widget.admin;
    final imports = admin.productImports;
    final manual = admin.manualProducts();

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
              onPressed: () {
                admin.loadProductImports();
                admin.loadProducts();
              },
              icon: const Icon(Icons.refresh),
              label: const Text('تحديث'),
            ),
            const SizedBox(width: 8),
            ElevatedButton.icon(
              onPressed: () async {
                await showProductBulkImportDialog(context, admin);
                if (!mounted) return;
                await admin.loadProductImports();
                await admin.loadProducts();
                setState(() {});
              },
              icon: const Icon(Icons.upload_file),
              label: const Text('رفع ملف Excel'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: imports.isEmpty && manual.isEmpty
              ? const Center(
                  child: Text(
                    'لا توجد ملفات مرفوعة بعد.\nاضغط «رفع ملف Excel» لإضافة منتجات.',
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
                      final count = admin.productsForImport(doc.id).length;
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
                            '$count منتج${uploadedAt.isNotEmpty ? ' — $uploadedAt' : ''}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'حذف الملف وكل منتجاته',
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
                    if (manual.isNotEmpty)
                      Card(
                        color: Colors.grey.shade50,
                        child: ListTile(
                          leading: Icon(Icons.inventory_2_outlined,
                              color: Colors.grey.shade700, size: 32),
                          title: const Text(
                            'منتجات يدوية (بدون ملف Excel)',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          subtitle: Text('${manual.length} منتج'),
                          trailing: const Icon(Icons.chevron_left),
                          onTap: () => setState(() {
                            _selectedImportId = '_manual';
                            _selectedFileName = 'منتجات يدوية';
                          }),
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }

  String _str(dynamic v) => v == null ? '' : v.toString().trim();

  num? _num(dynamic v) {
    if (v is num) return v;
    final t = _str(v).replaceAll(',', '');
    if (t.isEmpty) return null;
    return num.tryParse(t);
  }

  num? _excelListPrice(Map<String, dynamic> m) {
    final fromExcel = _num(m['excelListPrice']);
    if (fromExcel != null) return fromExcel;

    final old = _num(m['oldPrice']);
    final price = _num(m['price']);
    if (old != null && price != null && old != price) return old;
    return price ?? old;
  }

  String _excelDiscountPrice(Map<String, dynamic> m) {
    final fromExcel = _num(m['excelDiscountPrice']);
    if (fromExcel != null) return fromExcel.toString();

    final old = _num(m['oldPrice']);
    final price = _num(m['price']);
    if (old != null && price != null && old != price) {
      return price.toString();
    }
    return '';
  }

  bool _hasExcelDiscount(Map<String, dynamic> m) =>
      _excelDiscountPrice(m).isNotEmpty;

  String _yearRangeCell(Map<String, dynamic> m) {
    final yr = _str(m['yearRange']);
    if (yr.isNotEmpty) return yr;
    final model = _str(m['carModelName']);
    if (RegExp(r'^\d{4}\s*-\s*\d{4}$').hasMatch(model)) return model;
    return '';
  }

  Widget _excelHeaderCell(String text, {double minWidth = 100}) {
    return Container(
      width: minWidth,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFE2EFDA),
        border: Border.all(color: Colors.grey.shade400, width: 0.5),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w800,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _excelDataCell(
    String text, {
    double minWidth = 100,
    bool strike = false,
    Color? color,
  }) {
    return Container(
      width: minWidth,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300, width: 0.5),
      ),
      alignment: Alignment.centerRight,
      child: Text(
        text,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 12,
          decoration: strike ? TextDecoration.lineThrough : null,
          color: color,
        ),
      ),
    );
  }

  Widget _buildImportProductsList() {
    final admin = widget.admin;
    final importId = _selectedImportId!;
    final fileName = _selectedFileName ?? 'المنتجات';
    final rows = importId == '_manual'
        ? admin.manualProducts()
        : admin.productsForImport(importId);

    rows.sort((a, b) {
      final sa = a.data()['importSequence'];
      final sb = b.data()['importSequence'];
      if (sa is num && sb is num) return sa.compareTo(sb);
      if (sa is num) return -1;
      if (sb is num) return 1;
      return 0;
    });

    const headers = <(String, double)>[
      ('التسلسل', 56),
      ('اسم المادة', 140),
      ('الرمز', 150),
      ('الوصف', 180),
      ('السعر', 90),
      ('السعر بعد التخفيض', 110),
      ('براند القطعة', 110),
      ('المنشأ', 80),
      ('الضمان', 80),
      ('نوع السيارة', 100),
      ('فئة السيارة', 100),
      ('نطاق السنوات', 100),
      ('السنوات', 160),
      ('إجراءات', 100),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            IconButton(
              tooltip: 'رجوع',
              onPressed: () => setState(() {
                _selectedImportId = null;
                _selectedFileName = null;
              }),
              icon: const Icon(Icons.arrow_forward),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fileName,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w900,
                      fontSize: 17,
                    ),
                  ),
                  Text(
                    '${rows.length} صف — نفس ترتيب Excel',
                    style: const TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                ],
              ),
            ),
            OutlinedButton.icon(
              onPressed: () async {
                await admin.loadProducts();
                setState(() {});
              },
              icon: const Icon(Icons.refresh),
              label: const Text('تحديث'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: rows.isEmpty
              ? const Center(child: Text('لا توجد منتجات في هذا الملف'))
              : Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              for (final h in headers)
                                _excelHeaderCell(h.$1, minWidth: h.$2),
                            ],
                          ),
                          for (final doc in rows) ...[
                            Builder(
                              builder: (context) {
                                final m = doc.data();
                                final seq = m['importSequence'];
                                final listPrice = _excelListPrice(m);
                                final discount = _excelDiscountPrice(m);
                                final hasDiscount = _hasExcelDiscount(m);

                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _excelDataCell(
                                      seq == null ? '' : seq.toString(),
                                      minWidth: headers[0].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['productName']),
                                      minWidth: headers[1].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['materialNumber']),
                                      minWidth: headers[2].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['description']),
                                      minWidth: headers[3].$2,
                                    ),
                                    _excelDataCell(
                                      listPrice == null ? '' : listPrice.toString(),
                                      minWidth: headers[4].$2,
                                      strike: hasDiscount,
                                      color: hasDiscount ? Colors.grey : null,
                                    ),
                                    _excelDataCell(
                                      discount,
                                      minWidth: headers[5].$2,
                                      color: hasDiscount ? Colors.red.shade700 : null,
                                    ),
                                    _excelDataCell(
                                      _str(m['brandName']),
                                      minWidth: headers[6].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['origin']),
                                      minWidth: headers[7].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['warranty']),
                                      minWidth: headers[8].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['carType']),
                                      minWidth: headers[9].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['category']),
                                      minWidth: headers[10].$2,
                                    ),
                                    _excelDataCell(
                                      _yearRangeCell(m),
                                      minWidth: headers[11].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['carYear']),
                                      minWidth: headers[12].$2,
                                    ),
                                    Container(
                                      width: headers[13].$2,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                          width: 0.5,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          IconButton(
                                            tooltip: 'تعديل',
                                            visualDensity: VisualDensity.compact,
                                            onPressed: () async {
                                              final ok = await showProductEditDialog(
                                                context: context,
                                                admin: admin,
                                                productId: doc.id,
                                                data: m,
                                              );
                                              if (ok && mounted) setState(() {});
                                            },
                                            icon: const Icon(
                                              Icons.edit_outlined,
                                              size: 20,
                                            ),
                                          ),
                                          IconButton(
                                            tooltip: 'حذف',
                                            visualDensity: VisualDensity.compact,
                                            onPressed: () => _confirmDeleteProduct(
                                              context,
                                              doc.id,
                                              _str(m['productName']).isEmpty
                                                  ? _str(m['materialNumber'])
                                                  : _str(m['productName']),
                                            ),
                                            icon: Icon(
                                              Icons.delete_outline,
                                              size: 20,
                                              color: Colors.red.shade700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedImportId != null) {
      return _buildImportProductsList();
    }
    return _buildImportFilesList();
  }
}
