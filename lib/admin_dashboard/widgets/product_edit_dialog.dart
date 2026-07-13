import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';

Future<bool> showProductEditDialog({
  required BuildContext context,
  required AdminDashboardProvider admin,
  required String productId,
  required Map<String, dynamic> data,
}) async {
  final nameCtrl = TextEditingController(text: (data['productName'] ?? '').toString());
  final materialCtrl =
      TextEditingController(text: (data['materialNumber'] ?? '').toString());
  final descCtrl = TextEditingController(text: (data['description'] ?? '').toString());
  final brandCtrl = TextEditingController(text: (data['brandName'] ?? '').toString());
  final categoryCtrl = TextEditingController(text: (data['category'] ?? '').toString());
  final carTypeCtrl = TextEditingController(text: (data['carType'] ?? '').toString());
  final modelCtrl =
      TextEditingController(text: (data['carModelName'] ?? '').toString());
  final yearsCtrl = TextEditingController(text: (data['carYear'] ?? '').toString());
  final yearRangeCtrl =
      TextEditingController(text: (data['yearRange'] ?? '').toString());
  final originCtrl = TextEditingController(text: (data['origin'] ?? '').toString());
  final warrantyCtrl = TextEditingController(text: (data['warranty'] ?? '').toString());
  final waCtrl = TextEditingController(text: (data['whatsappPhone'] ?? '').toString());
  final qtyCtrl = TextEditingController(text: (data['quantity'] ?? '0').toString());

  final oldPrice = data['oldPrice'];
  final currentPrice = data['price'];
  final hasDiscount = oldPrice != null &&
      currentPrice != null &&
      oldPrice != currentPrice;

  final listPriceCtrl = TextEditingController(
    text: hasDiscount ? oldPrice.toString() : (currentPrice ?? '').toString(),
  );
  final discountPriceCtrl = TextEditingController(
    text: hasDiscount ? currentPrice.toString() : '',
  );

  var saving = false;

  final saved = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setDialog) => AlertDialog(
        title: const Text('تعديل المنتج'),
        content: SizedBox(
          width: 520,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'اسم المنتج'),
                ),
                TextField(
                  controller: materialCtrl,
                  decoration: const InputDecoration(labelText: 'الرمز'),
                ),
                TextField(
                  controller: descCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'الوصف'),
                ),
                TextField(
                  controller: listPriceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'السعر'),
                ),
                TextField(
                  controller: discountPriceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'السعر بعد التخفيض',
                    hintText: 'اتركه فارغاً لإلغاء التخفيض',
                  ),
                ),
                TextField(
                  controller: brandCtrl,
                  decoration: const InputDecoration(labelText: 'براند القطعة'),
                ),
                TextField(
                  controller: categoryCtrl,
                  decoration: const InputDecoration(labelText: 'فئة السيارة'),
                ),
                TextField(
                  controller: carTypeCtrl,
                  decoration: const InputDecoration(labelText: 'نوع السيارة'),
                ),
                TextField(
                  controller: modelCtrl,
                  decoration: const InputDecoration(labelText: 'الموديل'),
                ),
                TextField(
                  controller: yearRangeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'نطاق السنوات (عمود O)',
                    hintText: 'مثل 2004-2009',
                  ),
                ),
                TextField(
                  controller: yearsCtrl,
                  decoration: const InputDecoration(
                    labelText: 'السنوات (عمود P)',
                    hintText: 'مثل 2004,2005,2006',
                  ),
                ),
                TextField(
                  controller: originCtrl,
                  decoration: const InputDecoration(labelText: 'المنشأ'),
                ),
                TextField(
                  controller: warrantyCtrl,
                  decoration: const InputDecoration(labelText: 'الضمان'),
                ),
                TextField(
                  controller: qtyCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'الكمية'),
                ),
                TextField(
                  controller: waCtrl,
                  decoration: const InputDecoration(labelText: 'واتساب'),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: saving ? null : () => Navigator.pop(ctx, false),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: saving
                ? null
                : () async {
                    if (nameCtrl.text.trim().isEmpty) {
                      ScaffoldMessenger.of(ctx).showSnackBar(
                        const SnackBar(content: Text('اسم المنتج مطلوب')),
                      );
                      return;
                    }
                    setDialog(() => saving = true);
                    final listRaw =
                        listPriceCtrl.text.trim().replaceAll(',', '');
                    final discountRaw =
                        discountPriceCtrl.text.trim().replaceAll(',', '');
                    await admin.updateStoreProduct(
                      id: productId,
                      productName: nameCtrl.text,
                      materialNumber: materialCtrl.text,
                      description: descCtrl.text,
                      brandName: brandCtrl.text,
                      category: categoryCtrl.text,
                      carType: carTypeCtrl.text,
                      carModelName: modelCtrl.text,
                      carYear: yearsCtrl.text,
                      yearRange: yearRangeCtrl.text,
                      listPrice:
                          listRaw.isEmpty ? null : num.tryParse(listRaw),
                      discountPrice: discountRaw.isEmpty
                          ? null
                          : num.tryParse(discountRaw),
                      quantity: int.tryParse(qtyCtrl.text.trim()) ?? 0,
                      whatsappPhone: waCtrl.text,
                      origin: originCtrl.text,
                      warranty: warrantyCtrl.text,
                    );
                    if (ctx.mounted) Navigator.pop(ctx, true);
                  },
            child: saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('حفظ'),
          ),
        ],
      ),
    ),
  );

  nameCtrl.dispose();
  materialCtrl.dispose();
  descCtrl.dispose();
  brandCtrl.dispose();
  categoryCtrl.dispose();
  carTypeCtrl.dispose();
  modelCtrl.dispose();
  yearsCtrl.dispose();
  yearRangeCtrl.dispose();
  originCtrl.dispose();
  warrantyCtrl.dispose();
  waCtrl.dispose();
  qtyCtrl.dispose();
  listPriceCtrl.dispose();
  discountPriceCtrl.dispose();

  return saved == true;
}
