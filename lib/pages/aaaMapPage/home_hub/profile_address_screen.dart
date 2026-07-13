import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_cart_state.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

class ProfileAddressScreen extends StatefulWidget {
  const ProfileAddressScreen({super.key});

  @override
  State<ProfileAddressScreen> createState() => _ProfileAddressScreenState();
}

class _ProfileAddressScreenState extends State<ProfileAddressScreen> {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _areaCtrl = TextEditingController();
  final _streetCtrl = TextEditingController();
  final _nearestCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  String? _selectedGov;
  bool _loading = true;
  bool _saving = false;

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
    _loadProfileAddress();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _areaCtrl.dispose();
    _streetCtrl.dispose();
    _nearestCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadProfileAddress() async {
    final userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final uid = (userProvider.userApp.id ?? userProvider.userApp.token ?? '').toString().trim();
    if (uid.isEmpty) {
      if (!mounted) return;
      setState(() => _loading = false);
      return;
    }
    try {
      final doc = await _db.collection(UserApp.staticNameCollection()).doc(uid).get();
      final data = doc.data() ?? <String, dynamic>{};
      final rawAddress = data['spareDeliveryAddress'];
      final map = rawAddress is Map ? Map<String, dynamic>.from(rawAddress) : <String, dynamic>{};
      final parsed = SpareDeliveryAddress.fromMap(map);
      if (parsed != null) {
        _nameCtrl.text = parsed.fullName;
        _selectedGov = parsed.governorate;
        _areaCtrl.text = parsed.area;
        _streetCtrl.text = parsed.street;
        _nearestCtrl.text = parsed.nearestPoint;
        _phoneCtrl.text = parsed.phone;
      } else {
        _nameCtrl.text = (data['NameUser'] ?? '').toString();
        final gov = (data['RegionCode'] ?? '').toString();
        _selectedGov = _governorates.contains(gov) ? gov : null;
        _streetCtrl.text = (data['FullAddress'] ?? '').toString();
        _phoneCtrl.text = (data['MobileUser'] ?? '').toString();
      }
    } catch (_) {}
    if (!mounted) return;
    setState(() => _loading = false);
  }

  Future<void> _saveAddress() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final uid = (userProvider.userApp.id ?? userProvider.userApp.token ?? '').toString().trim();
    if (uid.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يجب تسجيل الدخول أولاً')),
      );
      return;
    }

    final address = SpareDeliveryAddress(
      fullName: _nameCtrl.text.trim(),
      governorate: (_selectedGov ?? '').trim(),
      area: _areaCtrl.text.trim(),
      street: _streetCtrl.text.trim(),
      nearestPoint: _nearestCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      saveAsDefault: true,
    );

    setState(() => _saving = true);
    try {
      await _db.collection(UserApp.staticNameCollection()).doc(uid).set({
        'spareDeliveryAddress': address.toMap(),
        'NameUser': address.fullName,
        'RegionCode': address.governorate,
        'FullAddress': '${address.area} - ${address.street}',
        'MobileUser': address.phone,
        'lastchangesession': DateTime.now().toIso8601String(),
      }, SetOptions(merge: true));

      userProvider.userApp.NameUser = address.fullName;
      userProvider.userApp.RegionCode = address.governorate;
      userProvider.userApp.FullAddress = '${address.area} - ${address.street}';
      userProvider.userApp.MobileUser = address.phone;
      userProvider.notifyListeners();

      SpareCartState.instance.setAddress(address);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حفظ العنوان بنجاح')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'الملف الشخصي - العنوان',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(14),
                children: [
                  TextFormField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(labelText: 'الاسم'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _governorates.contains(_selectedGov) ? _selectedGov : null,
                    decoration: const InputDecoration(labelText: 'المحافظة'),
                    items: _governorates
                        .map((g) => DropdownMenuItem<String>(value: g, child: Text(g)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedGov = v),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _areaCtrl,
                    decoration: const InputDecoration(labelText: 'المنطقة'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _streetCtrl,
                    decoration: const InputDecoration(labelText: 'الشارع'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _nearestCtrl,
                    decoration: const InputDecoration(labelText: 'أقرب نقطة'),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(labelText: 'رقم الهاتف'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _saving ? null : _saveAddress,
                    icon: _saving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.save),
                    label: const Text(
                      'حفظ العنوان',
                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
