import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_cart_state.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

class SpareCartScreen extends StatefulWidget {
  const SpareCartScreen({super.key});

  @override
  State<SpareCartScreen> createState() => _SpareCartScreenState();
}

class _SpareCartScreenState extends State<SpareCartScreen> {
  final SpareCartState _cart = SpareCartState.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  String _paymentMethod = 'cod';

  static const List<String> _governorates = <String>[
    'بغداد',
    'البصرة',
    'نينوى',
    'أربيل',
    'السليمانية',
    'دهوك',
    'كركوك',
    'صلاح الدين',
    'ديالى',
    'الأنبار',
    'بابل',
    'كربلاء',
    'النجف',
    'القادسية',
    'المثنى',
    'ذي قار',
    'ميسان',
    'واسط',
  ];

  @override
  void initState() {
    super.initState();
    _loadAddressFromUserProfile();
  }

  Future<void> _loadAddressFromUserProfile() async {
    if (_cart.hasAddress) return;
    final userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final uid = (userProvider.userApp.id ?? userProvider.userApp.token ?? '').toString().trim();
    if (uid.isEmpty) return;
    try {
      final doc = await _db.collection(UserApp.staticNameCollection()).doc(uid).get();
      final data = doc.data() ?? <String, dynamic>{};
      final raw = data['spareDeliveryAddress'];
      final parsed = raw is Map
          ? SpareDeliveryAddress.fromMap(Map<String, dynamic>.from(raw))
          : null;
      if (parsed != null) {
        _cart.setAddress(parsed);
      }
    } catch (_) {}
  }

  Future<void> _saveAddressToUserProfile(SpareDeliveryAddress address) async {
    final userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final uid = (userProvider.userApp.id ?? userProvider.userApp.token ?? '').toString().trim();
    if (uid.isEmpty) return;
    await _db.collection(UserApp.staticNameCollection()).doc(uid).set({
      'spareDeliveryAddress': address.toMap(),
      'NameUser': address.fullName,
      'RegionCode': address.governorate,
      'FullAddress': '${address.area} - ${address.street}',
      'MobileUser': address.phone,
      'lastchangesession': DateTime.now().toIso8601String(),
    }, SetOptions(merge: true));
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: _db.collection('app_config').doc('store_settings').snapshots(),
      builder: (context, snapshot) {
        final data = snapshot.data?.data();
        final rawFee = data?['shippingFeeIqd'];
        final shippingFee = rawFee is int
            ? rawFee
            : rawFee is num
                ? rawFee.toInt()
                : rawFee is String
                    ? (int.tryParse(rawFee) ?? 5000)
                    : 5000;
        return AnimatedBuilder(
          animation: _cart,
          builder: (_, __) {
            final subtotal = _cart.lines.fold<num>(0, (sum, l) {
              final p = l.unitPrice ?? 0;
              return sum + (p * l.quantity);
            });
            final totalWithShipping = subtotal + shippingFee;
            return Scaffold(
          appBar: AppBar(
            title: const Text(
              'سلة الطلب',
              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 20),
            children: [
              if (_cart.lines.isEmpty)
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: const Text(
                    'السلة فارغة حالياً',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
                  ),
                )
              else
                ..._cart.lines.map((line) {
                  return Card(
                    child: ListTile(
                      title: Text(
                        line.isOffer ? 'عرض: ${line.displayName}' : line.displayName,
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
                      ),
                      subtitle: Text(
                        line.unitPrice != null ? '${line.unitPrice} IQD' : 'بدون سعر',
                        textAlign: TextAlign.right,
                      ),
                      trailing: SizedBox(
                        width: 140,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              onPressed: () => _cart.increaseQty(line.lineId),
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                            Text(
                              '${line.quantity}',
                              style: const TextStyle(fontWeight: FontWeight.w800),
                            ),
                            IconButton(
                              onPressed: () => _cart.decreaseQty(line.lineId),
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                            IconButton(
                              onPressed: () => _cart.removeProduct(line.lineId),
                              icon: const Icon(Icons.delete_outline, color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: _showAddressSheet,
                icon: const Icon(Icons.add_location_alt_outlined),
                label: Text(
                  _cart.hasAddress ? 'تعديل العنوان' : 'إضافة عنوان',
                  style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
                ),
              ),
              if (_cart.address != null) ...[
                const SizedBox(height: 8),
                _AddressCard(address: _cart.address!),
              ],
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('المجموع الفرعي: $subtotal IQD'),
                      const SizedBox(height: 4),
                      Text('عمولة التوصيل: $shippingFee IQD'),
                      const Divider(height: 16),
                      Text(
                        'الإجمالي: $totalWithShipping IQD',
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      RadioListTile<String>(
                        value: 'cod',
                        groupValue: _paymentMethod,
                        onChanged: (v) => setState(() => _paymentMethod = v ?? 'cod'),
                        title: const Text(
                          'دفع عند الاستلام',
                          textAlign: TextAlign.right,
                          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
                        ),
                      ),
                      RadioListTile<String>(
                        value: 'online',
                        groupValue: _paymentMethod,
                        onChanged: null,
                        title: const Text(
                          'دفع اونلاين (قريباً)',
                          textAlign: TextAlign.right,
                          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700, color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _finishOrder(shippingFee: shippingFee, totalWithShipping: totalWithShipping),
                child: const Text(
                  'انتهيت',
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900),
                ),
              ),
            ],
          ),
        );
          },
        );
      },
    );
  }

  Future<void> _showAddressSheet() async {
    final nameCtrl = TextEditingController(text: _cart.address?.fullName ?? '');
    final areaCtrl = TextEditingController(text: _cart.address?.area ?? '');
    final streetCtrl = TextEditingController(text: _cart.address?.street ?? '');
    final nearestCtrl = TextEditingController(text: _cart.address?.nearestPoint ?? '');
    final phoneCtrl = TextEditingController(text: _cart.address?.phone ?? '');
    String? selectedGov = _cart.address?.governorate;
    bool saveAddress = _cart.address?.saveAsDefault ?? true;
    final formKey = GlobalKey<FormState>();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 12,
            left: 12,
            right: 12,
            top: 12,
          ),
          child: StatefulBuilder(
            builder: (ctx, setLocal) {
              return Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'بيانات العنوان',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: nameCtrl,
                        decoration: const InputDecoration(labelText: 'الاسم'),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: _governorates.contains(selectedGov) ? selectedGov : null,
                        decoration: const InputDecoration(labelText: 'المحافظة'),
                        items: _governorates
                            .map((g) => DropdownMenuItem<String>(value: g, child: Text(g)))
                            .toList(),
                        onChanged: (v) => setLocal(() => selectedGov = v),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: areaCtrl,
                        decoration: const InputDecoration(labelText: 'المنطقة'),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: streetCtrl,
                        decoration: const InputDecoration(labelText: 'الشارع'),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: nearestCtrl,
                        decoration: const InputDecoration(labelText: 'أقرب نقطة'),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: phoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(labelText: 'رقم الهاتف'),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                      ),
                      CheckboxListTile(
                        value: saveAddress,
                        onChanged: (v) => setLocal(() => saveAddress = v == true),
                        title: const Text('حفظ العنوان الحالي'),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () {
                          if (!(formKey.currentState?.validate() ?? false)) return;
                          final address = SpareDeliveryAddress(
                            fullName: nameCtrl.text.trim(),
                            governorate: (selectedGov ?? '').trim(),
                            area: areaCtrl.text.trim(),
                            street: streetCtrl.text.trim(),
                            nearestPoint: nearestCtrl.text.trim(),
                            phone: phoneCtrl.text.trim(),
                            saveAsDefault: saveAddress,
                          );
                          _cart.setAddress(address);
                          _saveAddressToUserProfile(address);
                          Navigator.of(ctx).pop();
                        },
                        child: const Text('حفظ العنوان'),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _finishOrder({
    required int shippingFee,
    required num totalWithShipping,
  }) {
    if (_cart.lines.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('السلة فارغة')),
      );
      return;
    }
    if (!_cart.hasAddress) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لا يمكن اتمام الطلب بدون عنوان')),
      );
      return;
    }
    _createOrder(
      shippingFee: shippingFee,
      totalWithShipping: totalWithShipping,
    );
  }

  Future<void> _createOrder({
    required int shippingFee,
    required num totalWithShipping,
  }) async {
    final address = _cart.address!;
    final orderNo = 'ORD-${DateTime.now().millisecondsSinceEpoch}';
    final items = _cart.lines.map((line) {
      if (line.isOffer) {
        final o = line.offer!;
        return {
          'itemType': 'offer',
          'offerId': o.id,
          'productId': o.id,
          'productName': o.displayTitle,
          'description': o.description,
          'imageUrl': o.imageUrl,
          'price': o.price ?? 0,
          'quantity': line.quantity,
        };
      }
      final p = line.product!;
      return {
        'itemType': 'product',
        'productId': p.id,
        'productName': p.productName,
        'imageUrl': p.imageUrl,
        'price': p.price ?? 0,
        'quantity': line.quantity,
        'brandName': p.brandName,
        'category': p.category,
        'carType': p.carType,
        'carModelName': p.carModelName,
        'carYear': p.carYear,
      };
    }).toList();
    final total = _cart.lines.fold<num>(0, (sum, l) {
      final p = l.unitPrice ?? 0;
      return sum + (p * l.quantity);
    });

    await _db.collection('store_orders').add({
      'orderNo': orderNo,
      'status': 'pending',
      'paymentMethod': _paymentMethod,
      'items': items,
      'itemsCount': _cart.totalItems,
      'subTotalAmount': total,
      'shippingFeeIqd': shippingFee,
      'totalAmount': totalWithShipping,
      'currency': 'IQD',
      'whatsappNumber': kAppWhatsAppNumber,
      'address': {
        'fullName': address.fullName,
        'governorate': address.governorate,
        'area': address.area,
        'street': address.street,
        'nearestPoint': address.nearestPoint,
        'phone': address.phone,
        'saveAsDefault': address.saveAsDefault,
      },
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    if (!mounted) return;
    _cart.clearAll();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم إرسال الطلب بنجاح ($orderNo)')),
    );
  }
}

class _AddressCard extends StatelessWidget {
  final SpareDeliveryAddress address;
  const _AddressCard({required this.address});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('الاسم: ${address.fullName}'),
            Text('المحافظة: ${address.governorate}'),
            Text('المنطقة: ${address.area}'),
            Text('الشارع: ${address.street}'),
            if (address.nearestPoint.trim().isNotEmpty) Text('أقرب نقطة: ${address.nearestPoint}'),
            Text('الهاتف: ${address.phone}'),
          ],
        ),
      ),
    );
  }
}
