import 'dart:math';
import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/FunServices/workshop_ask_notification_service.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/iraq_governorates.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_store_repository.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/widgets/workshop_category_car_pickers.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

/// نموذج مبسّط لإنشاء سؤال في «اسأل جحا».
class AskJuhaSimpleQuestionScreen extends StatefulWidget {
  const AskJuhaSimpleQuestionScreen({super.key});

  @override
  State<AskJuhaSimpleQuestionScreen> createState() =>
      _AskJuhaSimpleQuestionScreenState();
}

class _AskJuhaSimpleQuestionScreenState extends State<AskJuhaSimpleQuestionScreen> {
  final _questionCtrl = TextEditingController();
  final _repo = SpareStoreRepository();
  final _imagePicker = ImagePicker();
  static const String _pageKey = 'AskStage';

  List<SpareCategoryItem> _categories = [];
  List<SpareCarTypeItem> _carTypes = [];
  final Set<String> _selectedCategoryIds = {};
  final Set<String> _selectedCarTypeIds = {};
  String _governorate = '';
  String? _attachedImagePath;
  bool _loadingData = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadPickersData();
  }

  @override
  void dispose() {
    _questionCtrl.dispose();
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

  Future<String> _uploadAskImage({
    required Uint8List bytes,
    required String mime,
    required String originalName,
  }) async {
    try {
      final ext = pathF.extension(originalName).trim().isNotEmpty
          ? pathF.extension(originalName).trim()
          : '.jpg';
      final filename = '${const Uuid().v4()}$ext';
      final storagePath = 'uploads/ask_juha/$filename';
      final ref = FirebaseStorage.instance.ref().child(storagePath);
      await ref.putData(bytes, SettableMetadata(contentType: mime));
      return storagePath;
    } catch (_) {
      return '';
    }
  }

  Future<void> _pickImage() async {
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
      if (bytes.isEmpty) return;
      final mime = lookupMimeType(picked.name, headerBytes: bytes) ?? 'image/jpeg';
      final path = await _uploadAskImage(bytes: bytes, mime: mime, originalName: picked.name);
      if (!mounted) return;
      if (path.isEmpty) {
        showSnackBar(context, 'فشل رفع الصورة');
        return;
      }
      setState(() => _attachedImagePath = path);
    } catch (_) {
      if (mounted) showSnackBar(context, 'تعذر اختيار الصورة');
    }
  }

  bool _validate() {
    if (_questionCtrl.text.trim().isEmpty) {
      showSnackBar(context, 'اكتب سؤالك');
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
      showSnackBar(context, 'اختر علامة السيارة التي تسأل عنها');
      return false;
    }
    return true;
  }

  Future<void> _submit() async {
    if (_saving || !_validate()) return;
    setState(() => _saving = true);

    try {
      final auth = Provider.of<MyUsersApp_Provider>(context, listen: false);
      final gCore = Provider.of<GCoreMainProvider>(context, listen: false);
      final user = auth.userApp;
      final question = _questionCtrl.text.trim();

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
      core.CoreOrAsk = 'ask';
      core.UserOrStore = user.role.toString();
      core.JustReel = false;
      core.Index = Random().nextInt(900) + 100;
      core.DateCreated = DateTime.now().toUtc();
      core.DepartmentId = 'ask_general';
      core.CategoryId = '';
      core.StoreId = user.id;
      core.StoreName = user.NameUser;
      core.StoreImgLogo = MetaDataModel.fromMap(user.urlImageAvatar ?? MetaDataModel.staticToJsonID());
      core.Status_Show = 'online';
      core.ActionBackOffice = 'pending';
      core.ShowNumber = false;
      core.ShowPrice = 'private';
      core.currencyType = 'select';
      core.PriceVal = 0;
      core.ListAttributes = [];
      core.Governorate = _governorate;
      core.Phone_Contact = user.MobileUser.toString();
      core.Title = question;
      core.Description = question;
      core.ListMedia = [];

      final payload = core.toJson();
      payload['StoreCategoryIds'] = _selectedCategoryIds.toList();
      payload['StoreCategoryNames'] = categoryNames;
      payload['StoreCarTypeIds'] = _selectedCarTypeIds.toList();
      payload['StoreCarTypeNames'] = carTypeNames;
      payload['DateUpdate'] = DateTime.now().toIso8601String();
      if ((_attachedImagePath ?? '').isNotEmpty) {
        payload['ListMedia'] = [
          {
            'ViewerType': 'Image',
            'MediaType': 'Image',
            'MediaPath': {
              'filename': _attachedImagePath,
              'mime': 'image/jpeg',
              'filesize': 0,
            },
          },
        ];
      }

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
      final askId = (result['id'] ?? '').toString();
      if (askId.isEmpty) {
        showSnackBar(context, 'تعذر نشر السؤال');
        return;
      }

      final saved = CoreMainModel.fromMap(result);
      saved.AddEditMode = 2;
      gCore.addItem(context, _pageKey, saved);

      final senderImage =
          (user.urlImageAvatar?['filename'] ?? '').toString();
      await WorkshopAskNotificationService.notifyMatchingWorkshopsOnNewAsk(
        context,
        askDoc: result,
        askId: askId,
        senderId: user.id.toString(),
        senderName: user.NameUser.toString(),
        senderImageFilename: senderImage,
        senderRole: user.role.toString(),
      );

      if (!mounted) return;
      showSnackBar(context, 'تم نشر سؤالك بنجاح');
      Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) showSnackBar(context, 'حدث خطأ أثناء النشر');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'اسأل جحا',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _questionCtrl,
              maxLines: 4,
              textDirection: TextDirection.rtl,
              decoration: const InputDecoration(
                labelText: 'ما هو سؤالك؟ *',
                hintText: 'اكتب سؤالك بوضوح...',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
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
              allowMultipleCarTypes: false,
              carTypesSectionTitle: 'علامة السيارة',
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
                  // الزبون يختار علامة واحدة فقط.
                  if (_selectedCarTypeIds.contains(id)) {
                    _selectedCarTypeIds.clear();
                  } else {
                    _selectedCarTypeIds
                      ..clear()
                      ..add(id);
                  }
                });
              },
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.attach_file),
              label: Text(
                (_attachedImagePath ?? '').isEmpty
                    ? 'إرفاق صورة (اختياري)'
                    : 'تم إرفاق صورة — تغيير',
                style: const TextStyle(fontFamily: 'Cairo'),
              ),
            ),
            if ((_attachedImagePath ?? '').isNotEmpty) ...[
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  firebaseUploadPublicUrl(_attachedImagePath!),
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ],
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
                        'نشر السؤال',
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
