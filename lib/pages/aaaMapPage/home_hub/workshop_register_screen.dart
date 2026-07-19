import 'dart:math';
import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/iraq_governorates.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_store_repository.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/widgets/workshop_category_car_pickers.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

/// نموذج مبسّط لطلب تسجيل ورشة: اسم + صورة + محافظة + فئات + أنواع سيارات.
class WorkshopRegisterScreen extends StatefulWidget {
  const WorkshopRegisterScreen({super.key});

  @override
  State<WorkshopRegisterScreen> createState() => _WorkshopRegisterScreenState();
}

class _WorkshopRegisterScreenState extends State<WorkshopRegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _repo = SpareStoreRepository();
  final _imagePicker = ImagePicker();

  List<SpareCategoryItem> _categories = [];
  List<SpareCarTypeItem> _carTypes = [];
  final Set<String> _selectedCategoryIds = {};
  final Set<String> _selectedCarTypeIds = {};
  String _governorate = '';
  MetaDataModel? _workshopImage;
  bool _loadingData = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadPickersData();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadPickersData() async {
    setState(() => _loadingData = true);
    final results = await Future.wait([
      _repo.fetchCategories(),
      _repo.fetchCarMarks(),
    ]);
    if (!mounted) return;
    setState(() {
      _categories = results[0] as List<SpareCategoryItem>;
      _carTypes = results[1] as List<SpareCarTypeItem>;
      _loadingData = false;
    });
  }

  String _resolveWorkshopDepartmentId(GSpecialLocalDataProvider g) {
    bool workshopLike(SettingDepartmentModel d) {
      final ar = d.DepartmentAr.toString().toLowerCase();
      final id = d.Department.toString().toLowerCase();
      return ar.contains('ورش') ||
          ar.contains('صيانة') ||
          ar.contains('خدمات') ||
          ar.contains('ورشة') ||
          id.contains('workshop') ||
          id.contains('service');
    }

    final workshops =
        g.ListSettingDepartmentModel.where(workshopLike).toList();
    if (workshops.isNotEmpty) {
      return workshops.first.Department.toString();
    }
    return 'workshop_general';
  }

  Future<void> _pickWorkshopImage() async {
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

    try {
      final picked = await _imagePicker.pickImage(source: source);
      if (picked == null || !mounted) return;
      final bytes = await picked.readAsBytes();
      if (bytes.isEmpty) {
        showSnackBar(context, 'الصورة المختارة فارغة');
        return;
      }
      final mime = lookupMimeType(picked.name, headerBytes: bytes) ?? 'image/jpeg';
      final path = await _uploadImage(bytes: bytes, mime: mime, originalName: picked.name);
      if (path.isEmpty) {
        showSnackBar(context, 'فشل رفع صورة الورشة');
        return;
      }
      setState(() {
        _workshopImage = MetaDataModel.fromMap({
          'filename': path,
          'mime': mime,
          'filesize': bytes.length,
        });
      });
      showSnackBar(context, 'تم رفع صورة الورشة');
    } catch (_) {
      if (mounted) {
        showSnackBar(context, 'تعذر رفع الصورة');
      }
    }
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
      final storagePath = 'uploads/workshops/profile/$filename';
      final ref = FirebaseStorage.instance.ref().child(storagePath);
      await ref.putData(bytes, SettableMetadata(contentType: mime));
      return storagePath;
    } catch (_) {
      return '';
    }
  }

  bool _validate() {
    if (_nameCtrl.text.trim().isEmpty) {
      showSnackBar(context, 'أدخل اسم الورشة');
      return false;
    }
    if (_governorate.trim().isEmpty) {
      showSnackBar(context, 'اختر المحافظة');
      return false;
    }
    if (_selectedCategoryIds.isEmpty) {
      showSnackBar(context, 'اختر فئة واحدة على الأقل');
      return false;
    }
    if (_selectedCarTypeIds.isEmpty) {
      showSnackBar(context, 'اختر علامة سيارة واحدة على الأقل');
      return false;
    }
    return true;
  }

  Future<void> _submit() async {
    if (_saving || !_validate()) return;
    setState(() => _saving = true);

    try {
      final auth = Provider.of<MyUsersApp_Provider>(context, listen: false);
      final g = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
      final user = auth.userApp;
      final name = _nameCtrl.text.trim();

      final categoryNames = _categories
          .where((c) => _selectedCategoryIds.contains(c.id))
          .map((c) => c.name)
          .toList();
      final carTypeNames = _carTypes
          .where((c) => _selectedCarTypeIds.contains(c.id))
          .map((c) => c.name)
          .toList();

      final core = CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
      core.AddEditMode = 1;
      core.UserId = user.id;
      core.UserName = user.NameUser;
      core.UserImg = MetaDataModel.fromMap(user.urlImageAvatar ?? MetaDataModel.staticToJsonID());
      core.CoreOrAsk = 'core';
      core.UserOrStore = user.role.toString();
      core.JustReel = false;
      core.Index = Random().nextInt(900) + 100;
      core.DateCreated = DateTime.now().toUtc();
      core.ListMedia = [];
      core.DepartmentId = _resolveWorkshopDepartmentId(g);
      core.CategoryId = 'workshop_general';
      core.StoreId = user.id;
      core.StoreName = name;
      core.Title = name;
      core.Description = '';
      core.StoreImgLogo = _workshopImage ??
          MetaDataModel.fromMap(user.urlImageAvatar ?? MetaDataModel.staticToJsonID());
      core.Status_Show = 'offline';
      core.ActionBackOffice = 'pending';
      core.ShowNumber = false;
      core.ShowPrice = 'private';
      core.currencyType = 'select';
      core.PriceVal = 0;
      core.ListAttributes = [];
      core.Governorate = _governorate;
      core.Phone_Contact = user.MobileUser.toString();
      core.Operation = 'workshop_flow';

      final payload = core.toJson();
      payload['IsWorkshop'] = true;
      payload['Operation'] = 'workshop_flow';
      payload['ActionBackOffice'] = 'pending';
      payload['Status_Show'] = 'offline';
      payload['DateUpdate'] = DateTime.now().toIso8601String();
      payload['StoreCategoryIds'] = _selectedCategoryIds.toList();
      payload['StoreCategoryNames'] = categoryNames;
      payload['StoreCarTypeIds'] = _selectedCarTypeIds.toList();
      payload['StoreCarTypeNames'] = carTypeNames;

      final basicInfo = MDbBasicInfoFun();
      final result = await basicInfo.addAnyDocWithRetObjFun(
        CoreMainModel.staticNameCollection(),
        payload,
        user.token.toString(),
        const [],
        context,
        1,
      );

      if (!mounted) return;
      if (result['id'] != null && result['id'].toString().isNotEmpty) {
        showSnackBar(context, 'تم إرسال طلب الورشة. بانتظار موافقة الإدارة.');
        Navigator.of(context).pop(true);
      } else {
        showSnackBar(context, 'تعذر حفظ الطلب. حاول مرة أخرى.');
      }
    } catch (_) {
      if (mounted) {
        showSnackBar(context, 'حدث خطأ أثناء الحفظ');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final imagePath = (_workshopImage?.filename ?? '').toString();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'إضافة ورشة',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameCtrl,
              textDirection: TextDirection.rtl,
              decoration: const InputDecoration(
                labelText: 'اسم الورشة *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                'صورة الورشة',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: GestureDetector(
                onTap: _pickWorkshopImage,
                child: CircleAvatar(
                  radius: 48,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: imagePath.isNotEmpty
                      ? NetworkImage(firebaseUploadPublicUrl(imagePath))
                      : null,
                  child: imagePath.isEmpty
                      ? const Icon(Icons.add_a_photo_outlined, size: 32)
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _governorate.isEmpty ? null : _governorate,
              decoration: const InputDecoration(
                labelText: 'المحافظة *',
                border: OutlineInputBorder(),
              ),
              items: kIraqGovernorates
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (v) => setState(() => _governorate = v ?? ''),
            ),
            const SizedBox(height: 20),
            WorkshopCategoryCarPickers(
              categories: _categories,
              carTypes: _carTypes,
              selectedCategoryIds: _selectedCategoryIds,
              selectedCarTypeIds: _selectedCarTypeIds,
              categoriesLoading: _loadingData,
              carTypesLoading: _loadingData,
              allowMultipleCarTypes: true,
              carTypesSectionTitle: 'علامات السيارات التي تعمل بها',
              onCategoryToggle: (id) {
                setState(() {
                  if (_selectedCategoryIds.contains(id)) {
                    _selectedCategoryIds.remove(id);
                  } else {
                    _selectedCategoryIds.add(id);
                  }
                });
              },
              onCarTypeToggle: (id) {
                setState(() {
                  if (_selectedCarTypeIds.contains(id)) {
                    _selectedCarTypeIds.remove(id);
                  } else {
                    _selectedCarTypeIds.add(id);
                  }
                });
              },
            ),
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
                    : const Text(
                        'إرسال الطلب للمراجعة',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
