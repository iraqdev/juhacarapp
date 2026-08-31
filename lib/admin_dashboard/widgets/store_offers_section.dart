import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';
import 'package:juhacar/constants/global_variables.dart';

class StoreOffersSection extends StatelessWidget {
  final AdminDashboardProvider admin;
  const StoreOffersSection({super.key, required this.admin});

  @override
  Widget build(BuildContext context) {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final priceCtrl = TextEditingController();
    final sortCtrl = TextEditingController(text: '${admin.storeOffers.length + 1}');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'العروض',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900, fontSize: 18),
        ),
        const SizedBox(height: 8),
        const Text(
          'أضف صورة ووصفاً وسعراً. يظهر العرض كباكج كامل في سلايد العروض ويُشترى دفعة واحدة.',
          style: TextStyle(fontFamily: 'Cairo'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: titleCtrl,
          decoration: const InputDecoration(labelText: 'عنوان العرض'),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: descCtrl,
          maxLines: 3,
          decoration: const InputDecoration(labelText: 'وصف العرض'),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: priceCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'سعر العرض'),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 120,
              child: TextField(
                controller: sortCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'الترتيب'),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () async {
                if (titleCtrl.text.trim().isEmpty || descCtrl.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('أدخل العنوان والوصف')),
                  );
                  return;
                }
                final price = num.tryParse(priceCtrl.text.replaceAll(',', '').trim());
                final ok = await admin.createStoreOffer(
                  title: titleCtrl.text,
                  description: descCtrl.text,
                  price: price,
                  sortOrder: int.tryParse(sortCtrl.text) ?? 1,
                );
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(ok ? 'تمت إضافة العرض مع الصورة' : 'يجب اختيار صورة للعرض'),
                  ),
                );
                if (ok) {
                  titleCtrl.clear();
                  descCtrl.clear();
                  priceCtrl.clear();
                }
              },
              child: const Text('رفع صورة وإضافة العرض'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Expanded(
          child: ListView.builder(
            itemCount: admin.storeOffers.length,
            itemBuilder: (_, i) {
              final d = admin.storeOffers[i];
              final m = d.data();
              final title = TextEditingController(text: (m['title'] ?? '').toString());
              final desc = TextEditingController(text: (m['description'] ?? '').toString());
              final price = TextEditingController(text: '${m['price'] ?? ''}');
              final sort = TextEditingController(text: '${m['sortOrder'] ?? m['Index'] ?? ''}');
              final imagePath = (m['imageUrl'] ?? '').toString().trim();
              final imagePreview =
                  imagePath.isNotEmpty ? firebaseUploadPublicUrl(imagePath) : '';
              final visible = m['isVisible'] != false;
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 88,
                            height: 88,
                            child: imagePreview.isEmpty
                                ? const ColoredBox(
                                    color: Colors.white,
                                    child: Icon(Icons.local_offer_outlined),
                                  )
                                : Image.network(
                                    imagePreview,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) =>
                                        const Icon(Icons.broken_image_outlined),
                                  ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              children: [
                                TextField(
                                  controller: title,
                                  decoration: const InputDecoration(labelText: 'العنوان'),
                                ),
                                TextField(
                                  controller: desc,
                                  maxLines: 2,
                                  decoration: const InputDecoration(labelText: 'الوصف'),
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: price,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(labelText: 'السعر'),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    SizedBox(
                                      width: 90,
                                      child: TextField(
                                        controller: sort,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(labelText: 'ترتيب'),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(visible ? 'ظاهر' : 'مخفي'),
                          Switch(
                            value: visible,
                            onChanged: (v) async {
                              await admin.updateStoreOffer(
                                id: d.id,
                                title: title.text,
                                description: desc.text,
                                price: num.tryParse(price.text.replaceAll(',', '').trim()),
                                sortOrder: int.tryParse(sort.text) ?? 0,
                                isVisible: v,
                              );
                            },
                          ),
                          const Spacer(),
                          IconButton(
                            tooltip: 'تغيير الصورة',
                            onPressed: () async {
                              final ok = await admin.replaceStoreOfferImage(d.id);
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(ok ? 'تم تحديث الصورة' : 'لم تُختر صورة'),
                                ),
                              );
                            },
                            icon: const Icon(Icons.image_outlined),
                          ),
                          IconButton(
                            tooltip: 'حفظ',
                            onPressed: () async {
                              await admin.updateStoreOffer(
                                id: d.id,
                                title: title.text,
                                description: desc.text,
                                price: num.tryParse(price.text.replaceAll(',', '').trim()),
                                sortOrder: int.tryParse(sort.text) ?? 0,
                                isVisible: visible,
                              );
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('تم حفظ العرض')),
                              );
                            },
                            icon: const Icon(Icons.save_outlined),
                          ),
                          IconButton(
                            tooltip: 'حذف',
                            onPressed: () async {
                              final ok = await showDialog<bool>(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      title: const Text('تأكيد الحذف'),
                                      content: const Text('هل تريد حذف هذا العرض؟'),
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
                              if (!ok) return;
                              await admin.deleteStoreOffer(d.id);
                            },
                            icon: const Icon(Icons.delete_outline, color: Colors.red),
                          ),
                        ],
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
}
