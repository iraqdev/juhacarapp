import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';

class ProductDiscountsSection extends StatefulWidget {
  final AdminDashboardProvider admin;
  const ProductDiscountsSection({super.key, required this.admin});

  @override
  State<ProductDiscountsSection> createState() => _ProductDiscountsSectionState();
}

class _ProductDiscountsSectionState extends State<ProductDiscountsSection> {
  String? _selectedImportId;
  String? _selectedFileName;
  final Set<String> _selectedIds = {};
  final TextEditingController _minPriceCtrl = TextEditingController();
  final TextEditingController _maxPriceCtrl = TextEditingController();
  final TextEditingController _percentCtrl = TextEditingController();
  bool _showDiscountPanel = false;
  bool _applying = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.admin.loadProductImports();
      widget.admin.loadProducts();
    });
  }

  @override
  void dispose() {
    _minPriceCtrl.dispose();
    _maxPriceCtrl.dispose();
    _percentCtrl.dispose();
    super.dispose();
  }

  String _formatDate(dynamic ts) {
    if (ts is Timestamp) {
      final d = ts.toDate();
      return '${d.year}/${d.month}/${d.day} ${d.hour}:${d.minute.toString().padLeft(2, '0')}';
    }
    return '';
  }

  String _str(dynamic v) => v == null ? '' : v.toString().trim();

  num? _num(dynamic v) {
    if (v is num) return v;
    final t = _str(v).replaceAll(',', '');
    if (t.isEmpty) return null;
    return num.tryParse(t);
  }

  num? _baseListPrice(Map<String, dynamic> m) =>
      AdminDashboardProvider.productBaseListPrice(m);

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

  List<QueryDocumentSnapshot<Map<String, dynamic>>> _currentRows() {
    final admin = widget.admin;
    final importId = _selectedImportId;
    if (importId == null) return const [];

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
    return rows;
  }

  void _toggleSelectAll(bool? value) {
    final rows = _currentRows();
    setState(() {
      if (value == true) {
        _selectedIds.addAll(rows.map((d) => d.id));
      } else {
        _selectedIds.removeAll(rows.map((d) => d.id));
      }
    });
  }

  void _selectByPriceRange() {
    final min = _num(_minPriceCtrl.text);
    final max = _num(_maxPriceCtrl.text);
    if (min == null && max == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل أدنى سعر أو أعلى سعر')),
      );
      return;
    }

    final rows = _currentRows();
    setState(() {
      for (final doc in rows) {
        final base = _baseListPrice(doc.data());
        if (base == null) continue;
        if (min != null && base < min) continue;
        if (max != null && base > max) continue;
        _selectedIds.add(doc.id);
      }
    });
  }

  Future<void> _applyDiscount() async {
    final percent = _num(_percentCtrl.text);
    if (percent == null || percent <= 0 || percent >= 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل نسبة تخفيض بين 1 و 99')),
      );
      return;
    }
    if (_selectedIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('حدد منتجاً واحداً على الأقل')),
      );
      return;
    }

    setState(() => _applying = true);
    final count = await widget.admin.applyPercentageDiscountToProducts(
      productIds: _selectedIds.toList(),
      percent: percent,
    );
    if (!mounted) return;
    setState(() => _applying = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم تطبيق التخفيض على $count منتج')),
    );
    setState(() {});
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
                'ملفات Excel — التخفيضات',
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
                setState(() {});
              },
              icon: const Icon(Icons.refresh),
              label: const Text('تحديث'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: imports.isEmpty && manual.isEmpty
              ? const Center(
                  child: Text(
                    'لا توجد ملفات مرفوعة.\nارفع المنتجات من قسم «المنتجات» أولاً.',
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
                            color: Colors.orange,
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
                          trailing: const Icon(Icons.chevron_left),
                          onTap: () => setState(() {
                            _selectedImportId = doc.id;
                            _selectedFileName = fileName;
                            _selectedIds.clear();
                            _showDiscountPanel = false;
                          }),
                        ),
                      );
                    }),
                    if (manual.isNotEmpty)
                      Card(
                        color: Colors.grey.shade50,
                        child: ListTile(
                          leading: Icon(
                            Icons.inventory_2_outlined,
                            color: Colors.grey.shade700,
                            size: 32,
                          ),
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
                            _selectedIds.clear();
                            _showDiscountPanel = false;
                          }),
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildDiscountToolbar(List<QueryDocumentSnapshot<Map<String, dynamic>>> rows) {
    final allSelected =
        rows.isNotEmpty && rows.every((d) => _selectedIds.contains(d.id));
    final someSelected = rows.any((d) => _selectedIds.contains(d.id));

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      value: allSelected
                          ? true
                          : (someSelected ? null : false),
                      tristate: true,
                      onChanged: _toggleSelectAll,
                    ),
                    Text(
                      'تحديد الكل (${_selectedIds.length})',
                      style: const TextStyle(fontFamily: 'Cairo'),
                    ),
                  ],
                ),
                SizedBox(
                  width: 100,
                  child: TextField(
                    controller: _minPriceCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'أدنى سعر',
                      isDense: true,
                    ),
                  ),
                ),
                SizedBox(
                  width: 100,
                  child: TextField(
                    controller: _maxPriceCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'أعلى سعر',
                      isDense: true,
                    ),
                  ),
                ),
                OutlinedButton(
                  onPressed: _selectByPriceRange,
                  child: const Text('تحديد حسب السعر'),
                ),
                ElevatedButton.icon(
                  onPressed: () => setState(
                    () => _showDiscountPanel = !_showDiscountPanel,
                  ),
                  icon: const Icon(Icons.percent),
                  label: const Text('تخفيض'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade700,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            if (_showDiscountPanel) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  SizedBox(
                    width: 140,
                    child: TextField(
                      controller: _percentCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'نسبة التخفيض %',
                        hintText: 'مثل 5',
                        suffixText: '%',
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _applying ? null : _applyDiscount,
                    child: _applying
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('تطبيق على المحدد'),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'مثال: 5% يخصم من السعر الأساسي ويظهر في التطبيق سعر قديم مشطوب',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildImportProductsList() {
    final admin = widget.admin;
    final fileName = _selectedFileName ?? 'المنتجات';
    final rows = _currentRows();

    const headers = <(String, double)>[
      ('تحديد', 52),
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
                _selectedIds.clear();
                _showDiscountPanel = false;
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
        _buildDiscountToolbar(rows),
        Expanded(
          child: rows.isEmpty
              ? const Center(child: Text('لا توجد منتجات في هذا الملف'))
              : Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: SingleChildScrollView(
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
                          for (final doc in rows)
                            Builder(
                              builder: (context) {
                                final m = doc.data();
                                final seq = m['importSequence'];
                                final listPrice = _excelListPrice(m);
                                final discount = _excelDiscountPrice(m);
                                final hasDiscount = _hasExcelDiscount(m);
                                final checked = _selectedIds.contains(doc.id);

                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: headers[0].$2,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: checked
                                            ? Colors.orange.shade50
                                            : Colors.white,
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                          width: 0.5,
                                        ),
                                      ),
                                      child: Checkbox(
                                        value: checked,
                                        onChanged: (v) {
                                          setState(() {
                                            if (v == true) {
                                              _selectedIds.add(doc.id);
                                            } else {
                                              _selectedIds.remove(doc.id);
                                            }
                                          });
                                        },
                                      ),
                                    ),
                                    _excelDataCell(
                                      seq == null ? '' : seq.toString(),
                                      minWidth: headers[1].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['productName']),
                                      minWidth: headers[2].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['materialNumber']),
                                      minWidth: headers[3].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['description']),
                                      minWidth: headers[4].$2,
                                    ),
                                    _excelDataCell(
                                      listPrice == null
                                          ? ''
                                          : listPrice.toString(),
                                      minWidth: headers[5].$2,
                                      strike: hasDiscount,
                                      color: hasDiscount ? Colors.grey : null,
                                    ),
                                    _excelDataCell(
                                      discount,
                                      minWidth: headers[6].$2,
                                      color: hasDiscount
                                          ? Colors.red.shade700
                                          : null,
                                    ),
                                    _excelDataCell(
                                      _str(m['brandName']),
                                      minWidth: headers[7].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['origin']),
                                      minWidth: headers[8].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['warranty']),
                                      minWidth: headers[9].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['carType']),
                                      minWidth: headers[10].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['category']),
                                      minWidth: headers[11].$2,
                                    ),
                                    _excelDataCell(
                                      _yearRangeCell(m),
                                      minWidth: headers[12].$2,
                                    ),
                                    _excelDataCell(
                                      _str(m['carYear']),
                                      minWidth: headers[13].$2,
                                    ),
                                  ],
                                );
                              },
                            ),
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
