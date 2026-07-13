import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';

Future<bool> showUserEditDialog({
  required BuildContext context,
  required AdminDashboardProvider admin,
  required String userId,
  required Map<String, dynamic> data,
}) async {
  final nameCtrl = TextEditingController(text: (data['NameUser'] ?? '').toString());
  final mobileCtrl =
      TextEditingController(text: (data['MobileUser'] ?? '').toString());
  final emailCtrl = TextEditingController(text: (data['EmailUser'] ?? '').toString());
  final roleCtrl = TextEditingController(text: (data['role'] ?? 'user').toString());
  final regionCtrl =
      TextEditingController(text: (data['RegionCode'] ?? '').toString());
  final addressCtrl =
      TextEditingController(text: (data['FullAddress'] ?? '').toString());
  final genderCtrl =
      TextEditingController(text: (data['GenderUser'] ?? '').toString());
  final birthCtrl =
      TextEditingController(text: (data['BirthDayUser'] ?? '').toString());
  final civilCtrl = TextEditingController(
    text: (data['CivilIdentityNumber'] ?? '').toString(),
  );
  final storeNameCtrl =
      TextEditingController(text: (data['StoreName'] ?? '').toString());

  var saving = false;

  final saved = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setDialog) => AlertDialog(
        title: const Text(
          'تعديل المستخدم',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900),
        ),
        content: SizedBox(
          width: 480,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'الاسم'),
                ),
                TextField(
                  controller: mobileCtrl,
                  decoration: const InputDecoration(labelText: 'رقم الجوال'),
                ),
                TextField(
                  controller: emailCtrl,
                  decoration: const InputDecoration(labelText: 'البريد'),
                ),
                TextField(
                  controller: roleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'الدور',
                    hintText: 'user / admin / store',
                  ),
                ),
                TextField(
                  controller: regionCtrl,
                  decoration: const InputDecoration(labelText: 'المحافظة / المنطقة'),
                ),
                TextField(
                  controller: addressCtrl,
                  decoration: const InputDecoration(labelText: 'العنوان'),
                ),
                TextField(
                  controller: genderCtrl,
                  decoration: const InputDecoration(labelText: 'الجنس'),
                ),
                TextField(
                  controller: birthCtrl,
                  decoration: const InputDecoration(labelText: 'تاريخ الميلاد'),
                ),
                TextField(
                  controller: civilCtrl,
                  decoration: const InputDecoration(labelText: 'رقم الهوية'),
                ),
                TextField(
                  controller: storeNameCtrl,
                  decoration: const InputDecoration(labelText: 'اسم المتجر'),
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
          FilledButton(
            onPressed: saving
                ? null
                : () async {
                    setDialog(() => saving = true);
                    await admin.updateAppUser(
                      id: userId,
                      fields: {
                        'NameUser': nameCtrl.text.trim(),
                        'MobileUser': mobileCtrl.text.trim(),
                        'EmailUser': emailCtrl.text.trim(),
                        'role': roleCtrl.text.trim().isEmpty
                            ? 'user'
                            : roleCtrl.text.trim(),
                        'RegionCode': regionCtrl.text.trim(),
                        'FullAddress': addressCtrl.text.trim(),
                        'GenderUser': genderCtrl.text.trim(),
                        'BirthDayUser': birthCtrl.text.trim(),
                        'CivilIdentityNumber': civilCtrl.text.trim(),
                        'StoreName': storeNameCtrl.text.trim(),
                      },
                    );
                    if (ctx.mounted) Navigator.pop(ctx, true);
                  },
            child: saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('حفظ'),
          ),
        ],
      ),
    ),
  );

  nameCtrl.dispose();
  mobileCtrl.dispose();
  emailCtrl.dispose();
  roleCtrl.dispose();
  regionCtrl.dispose();
  addressCtrl.dispose();
  genderCtrl.dispose();
  birthCtrl.dispose();
  civilCtrl.dispose();
  storeNameCtrl.dispose();

  return saved == true;
}
