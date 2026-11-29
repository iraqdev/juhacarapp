import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/models/bulk_product_import.dart';
import 'package:juhacar/admin_dashboard/services/admin_storage_service.dart';
import 'package:juhacar/admin_dashboard/services/car_marks_excel_import_service.dart';
import 'package:juhacar/admin_dashboard/services/product_bulk_import_service.dart';
import 'package:juhacar/ramiwork/spare_store_field_values.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/firebase_schema.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/models/workshop_post_item.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/workshop_posts_repository.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/startup_hub_remote_config.dart';

class AdminDashboardProvider extends ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final AdminStorageService _storageService = AdminStorageService();
  final Map<String, String> _workshopDocSource = <String, String>{};

  bool loading = false;
  String? initError;
  String productSearch = '';

  List<QueryDocumentSnapshot<Map<String, dynamic>>> banners = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> storeOffers = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> carTradeBanners = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> brands = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> categories = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> carTypes = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> carMarks = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> carMarkImports = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> carModels = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> sections = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> products = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> productImports = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> orders = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> workshopDepartments = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> workshopPosts = [];
  String? workshopGovernorateFilter;
  String workshopSearch = '';
  Map<String, int> workshopDiagnostics = <String, int>{};
  List<String> workshopDiagnosticSamples = <String>[];

  int totalProducts = 0;
  int totalOrders = 0;
  int shippingFeeIqd = 5000;

  static const String _coreItemsCollection = FirebaseSchema.coreItems;

  Future<void> _safeLoad(String label, Future<void> Function() action) async {
    try {
      await action();
    } catch (e) {
      initError ??= 'تعذر تحميل $label';
      debugPrint('admin_dashboard load $label failed: $e');
    }
  }

  Future<void> initialize() async {
    loading = true;
    initError = null;
    notifyListeners();
    try {
      await Future.wait([
        _safeLoad('الإحصائيات', loadStats),
        _safeLoad('إعدادات المتجر', loadStoreSettings),
        _safeLoad('البانرات', loadBanners),
        _safeLoad('العروض', loadStoreOffers),
        _safeLoad('بانرات بيع السيارات', loadCarTradeBanners),
        _safeLoad('الماركات', loadBrands),
        _safeLoad('الفئات', loadCategories),
        _safeLoad('أنواع السيارات', loadCarTypes),
        _safeLoad('علامات السيارات', loadCarMarks),
        _safeLoad('ملفات علامات السيارات', loadCarMarkImports),
        _safeLoad('موديلات السيارات', loadCarModels),
        _safeLoad('الأقسام', loadSections),
        _safeLoad('المنتجات', loadProducts),
        _safeLoad('ملفات الاستيراد', loadProductImports),
        _safeLoad('الطلبات', loadOrders),
        _safeLoad('أقسام الورش', loadWorkshopDepartments),
        _safeLoad('طلبات الورش', loadWorkshopPosts),
        _safeLoad('الشاشة الرئيسية', loadStartupHubTiles),
      ]);
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// معرّفات البطاقات الأربع (ثابتة في التطبيق).
  static const List<String> startupHubIds = [
    'spare',
    'workshops',
    'cars',
    'ask',
  ];

  /// من Firestore: `app_config/startup_hub` → حقل `tiles` لكل معرّف.
  Map<String, Map<String, String>> startupHubTiles = {};

  /// ألوان تدرج بطاقات المسارات الثلاث الأولى + بطاقة «اسأل» (`hubCardTheme`).
  StartupHubCardTheme startupHubCardTheme = StartupHubCardTheme.fallback;

  Future<void> loadStartupHubTiles() async {
    final doc = await _db.collection('app_config').doc('startup_hub').get();
    startupHubTiles = {};
    startupHubCardTheme = StartupHubCardTheme.fallback;
    if (doc.exists && doc.data() != null) {
      final data = doc.data()!;
      final tiles = data['tiles'];
      if (tiles is Map) {
        for (final id in startupHubIds) {
          final t = tiles[id];
          if (t is Map) {
            startupHubTiles[id] = {
              'title': (t['title'] ?? '').toString(),
              'backgroundImageUrl':
                  (t['backgroundImageUrl'] ?? '').toString(),
            };
          }
        }
      }
      startupHubCardTheme =
          StartupHubCardTheme.fromFirestore(data['hubCardTheme']);
    }
    notifyListeners();
  }

  Future<void> saveStartupHubCardTheme(StartupHubCardTheme theme) async {
    final ref = _db.collection('app_config').doc('startup_hub');
    await ref.set(
      {
        'hubCardTheme': theme.toFirestoreMap(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
    await loadStartupHubTiles();
  }

  Future<void> saveStartupHubTile({
    required String id,
    required String title,
    required String backgroundImageUrl,
  }) async {
    final ref = _db.collection('app_config').doc('startup_hub');
    await _db.runTransaction((transaction) async {
      final snap = await transaction.get(ref);
      final merged = <String, dynamic>{};
      if (snap.exists && snap.data()?['tiles'] is Map) {
        merged.addAll(
            Map<String, dynamic>.from(snap.data()!['tiles'] as Map));
      }
      merged[id] = {
        'title': title.trim(),
        'backgroundImageUrl': backgroundImageUrl.trim(),
      };
      transaction.set(
        ref,
        {
          'tiles': merged,
          'updatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    });
    await loadStartupHubTiles();
  }

  Future<String?> pickAndUploadStartupHubBackground() async {
    return _storageService.pickCompressAndUploadImage(
      folder: 'uploads/startup_hub',
    );
  }

  Future<void> loadStats() async {
    final p = await _db.collection('store_products').count().get();
    totalProducts = p.count ?? 0;
    try {
      final o = await _db.collection('store_orders').count().get();
      totalOrders = o.count ?? 0;
    } catch (_) {
      totalOrders = 0;
    }
  }

  Future<void> loadStoreSettings() async {
    final doc = await _db.collection('app_config').doc('store_settings').get();
    if (doc.exists && doc.data() != null) {
      final raw = doc.data()!['shippingFeeIqd'];
      if (raw is int) {
        shippingFeeIqd = raw;
      } else if (raw is num) {
        shippingFeeIqd = raw.toInt();
      } else if (raw is String) {
        shippingFeeIqd = int.tryParse(raw) ?? 5000;
      } else {
        shippingFeeIqd = 5000;
      }
    } else {
      shippingFeeIqd = 5000;
    }
    notifyListeners();
  }

  Future<void> saveStoreSettings({
    required int shippingFee,
  }) async {
    final fixed = shippingFee < 0 ? 0 : shippingFee;
    await _db.collection('app_config').doc('store_settings').set({
      'shippingFeeIqd': fixed,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    shippingFeeIqd = fixed;
    notifyListeners();
  }

  Future<void> loadBanners() async {
    try {
      final snap = await _db.collection('banners').orderBy('Index').get();
      banners = snap.docs;
    } catch (_) {
      final snap = await _db.collection('banners').limit(200).get();
      banners = snap.docs;
    }
    notifyListeners();
  }

  Future<void> loadStoreOffers() async {
    try {
      final snap = await _db.collection('store_offers').orderBy('sortOrder').get();
      storeOffers = snap.docs;
    } catch (_) {
      final snap = await _db.collection('store_offers').limit(200).get();
      storeOffers = snap.docs;
    }
    notifyListeners();
  }

  Future<bool> createStoreOffer({
    required String title,
    required String description,
    required num? price,
    required int sortOrder,
  }) async {
    final path = await _storageService.pickCompressAndUploadImage(
      folder: 'uploads/store_offers',
    );
    if (path == null || path.isEmpty) return false;
    await _db.collection('store_offers').add({
      'title': title.trim(),
      'description': description.trim(),
      'price': price,
      'imageUrl': path,
      'isVisible': true,
      'sortOrder': sortOrder,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await loadStoreOffers();
    return true;
  }

  Future<void> updateStoreOffer({
    required String id,
    required String title,
    required String description,
    required num? price,
    required int sortOrder,
    required bool isVisible,
  }) async {
    await _db.collection('store_offers').doc(id).update({
      'title': title.trim(),
      'description': description.trim(),
      'price': price,
      'sortOrder': sortOrder,
      'isVisible': isVisible,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await loadStoreOffers();
  }

  Future<bool> replaceStoreOfferImage(String id) async {
    final path = await _storageService.pickCompressAndUploadImage(
      folder: 'uploads/store_offers',
    );
    if (path == null || path.isEmpty) return false;
    await _db.collection('store_offers').doc(id).update({
      'imageUrl': path,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await loadStoreOffers();
    return true;
  }

  Future<void> deleteStoreOffer(String id) async {
    await _db.collection('store_offers').doc(id).delete();
    await loadStoreOffers();
  }

  Future<void> loadCarTradeBanners() async {
    try {
      final snap = await _db.collection('car_trade_banners').orderBy('Index').get();
      carTradeBanners = snap.docs;
    } catch (_) {
      final snap = await _db.collection('car_trade_banners').limit(200).get();
      carTradeBanners = snap.docs;
    }
    notifyListeners();
  }

  Future<void> loadBrands() async {
    try {
      final snap = await _db.collection('store_brands').orderBy('name').get();
      brands = snap.docs;
    } catch (_) {
      final snap = await _db.collection('store_brands').limit(500).get();
      brands = snap.docs;
    }
    notifyListeners();
  }

  Future<void> loadCategories() async {
    try {
      final snap = await _db.collection('store_categories').orderBy('name').get();
      categories = snap.docs;
    } catch (_) {
      final snap = await _db.collection('store_categories').limit(500).get();
      categories = snap.docs;
    }
    notifyListeners();
  }

  Future<void> loadCarTypes() async {
    try {
      final snap = await _db.collection('store_car_types').orderBy('name').get();
      carTypes = snap.docs;
    } catch (_) {
      final snap = await _db.collection('store_car_types').limit(500).get();
      carTypes = snap.docs;
    }
    notifyListeners();
  }

  /// علامات السيارات للورش + سؤال الزبون (منفصلة عن متجر القطع).
  Future<void> loadCarMarks() async {
    try {
      final snap = await _db.collection('car_marks').orderBy('nameAr').get();
      carMarks = snap.docs;
    } catch (_) {
      final snap = await _db.collection('car_marks').limit(500).get();
      carMarks = snap.docs;
    }
    notifyListeners();
  }

  Future<void> loadCarMarkImports() async {
    try {
      final snap = await _db
          .collection('car_mark_imports')
          .orderBy('createdAt', descending: true)
          .limit(200)
          .get();
      carMarkImports = snap.docs;
    } catch (_) {
      final snap = await _db.collection('car_mark_imports').limit(200).get();
      carMarkImports = snap.docs;
    }
    notifyListeners();
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> carMarksForImport(
    String importId,
  ) {
    String? fileName;
    for (final doc in carMarkImports) {
      if (doc.id == importId) {
        fileName = (doc.data()['fileName'] ?? '').toString();
        break;
      }
    }
    return carMarks.where((d) {
      final m = d.data();
      if ((m['importId'] ?? '').toString() == importId) return true;
      if (fileName != null &&
          fileName.isNotEmpty &&
          (m['importFileName'] ?? '').toString() == fileName) {
        return true;
      }
      return false;
    }).toList();
  }

  Future<void> deleteCarMark(String id) async {
    await _db.collection('car_marks').doc(id).delete();
    await loadCarMarks();
    await loadCarMarkImports();
  }

  /// يحذف سجل رفع Excel وجميع علاماته.
  Future<int> deleteCarMarkImportBatch(String importId) async {
    String? fileName;
    final importDoc =
        await _db.collection('car_mark_imports').doc(importId).get();
    if (importDoc.exists) {
      fileName = (importDoc.data()?['fileName'] ?? '').toString().trim();
    }

    final markIds = <String>{};
    final byImportId = await _db
        .collection('car_marks')
        .where('importId', isEqualTo: importId)
        .get();
    for (final d in byImportId.docs) {
      markIds.add(d.id);
    }
    if (fileName != null && fileName.isNotEmpty) {
      final byFileName = await _db
          .collection('car_marks')
          .where('importFileName', isEqualTo: fileName)
          .get();
      for (final d in byFileName.docs) {
        markIds.add(d.id);
      }
    }

    final idList = markIds.toList();
    for (var i = 0; i < idList.length; i += 500) {
      final batch = _db.batch();
      for (final id in idList.skip(i).take(500)) {
        batch.delete(_db.collection('car_marks').doc(id));
      }
      await batch.commit();
    }

    await _db.collection('car_mark_imports').doc(importId).delete();
    await loadCarMarks();
    await loadCarMarkImports();
    notifyListeners();
    return idList.length;
  }

  /// يستورد ورقة «نوع السيارة» كملف Excel جديد (مثل شاشة المنتجات).
  Future<({int imported, int withIcon, String? error})> importCarMarksFromExcel({
    required Uint8List excelBytes,
    required String excelFileName,
    void Function(int done, int total)? onProgress,
  }) async {
    try {
      final rows = CarMarksExcelImportService.parse(excelBytes);
      if (rows.isEmpty) {
        return (
          imported: 0,
          withIcon: 0,
          error:
              'لم يُعثر على صفوف في ورقة «نوع السيارة». تأكد أن العمود B فيه الاسم بالعربي.',
        );
      }

      final importRef = await _db.collection('car_mark_imports').add({
        'fileName': excelFileName.trim(),
        'markCount': 0,
        'createdAt': FieldValue.serverTimestamp(),
      });
      final importId = importRef.id;

      var imported = 0;
      var withIcon = 0;
      for (var i = 0; i < rows.length; i++) {
        final row = rows[i];
        onProgress?.call(i + 1, rows.length);
        String logoUrl = '';
        if (row.iconBytes != null && row.iconBytes!.isNotEmpty) {
          logoUrl = await _storageService.compressAndUploadLogoBytes(
            row.iconBytes!,
            folder: 'uploads/car_marks',
            maxWidth: 512,
          );
          withIcon++;
        }
        await _db.collection('car_marks').add({
          'nameAr': row.nameAr,
          'nameEn': row.nameEn,
          'name': row.nameAr,
          'logoUrl': logoUrl,
          'sortOrder': i,
          'importId': importId,
          'importFileName': excelFileName.trim(),
          'createdAt': FieldValue.serverTimestamp(),
        });
        imported++;
      }
      await importRef.update({'markCount': imported});
      await loadCarMarks();
      await loadCarMarkImports();
      return (imported: imported, withIcon: withIcon, error: null);
    } catch (e) {
      return (imported: 0, withIcon: 0, error: e.toString());
    }
  }

  Future<void> loadCarModels() async {
    try {
      final snap =
          await _db.collection('store_car_models').orderBy('carTypeName').get();
      carModels = snap.docs;
    } catch (_) {
      final snap = await _db.collection('store_car_models').limit(1000).get();
      carModels = snap.docs;
    }
    notifyListeners();
  }

  Future<bool> createCarType(String name) async {
    final path = await _storageService.pickCompressAndUploadImage(
      folder: 'uploads/car_types',
      maxWidth: 512,
      quality: 82,
    );
    if (path == null || path.isEmpty) return false;
    await _db.collection('store_car_types').add({
      'name': name,
      'logoUrl': path,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await loadCarTypes();
    return true;
  }

  Future<void> deleteCarType(String id) async {
    await _db.collection('store_car_types').doc(id).delete();
    await loadCarTypes();
  }

  Future<bool> replaceCarTypeLogo(String id) async {
    final path = await _storageService.pickCompressAndUploadImage(
      folder: 'uploads/car_types',
      maxWidth: 512,
      quality: 82,
    );
    if (path == null || path.isEmpty) return false;
    await _db.collection('store_car_types').doc(id).update({
      'logoUrl': path,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await loadCarTypes();
    return true;
  }

  Future<bool> replaceCarModelImage(String id) async {
    final path = await _storageService.pickCompressAndUploadImage(
      folder: 'uploads/car_models',
      maxWidth: 800,
      quality: 82,
    );
    if (path == null || path.isEmpty) return false;
    await _db.collection('store_car_models').doc(id).update({
      'imageUrl': path,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await loadCarModels();
    return true;
  }

  Future<void> createCarModel({
    required String carTypeId,
    required String carTypeName,
    required String modelName,
    required String year,
  }) async {
    await _db.collection('store_car_models').add({
      'carTypeId': carTypeId,
      'carTypeName': carTypeName,
      'modelName': modelName,
      'year': year,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await loadCarModels();
  }

  Future<void> deleteCarModel(String id) async {
    await _db.collection('store_car_models').doc(id).delete();
    await loadCarModels();
  }

  /// حذف عدة موديلات/سنوات دفعة واحدة من Firestore.
  Future<int> deleteCarModelsByIds(List<String> ids) async {
    if (ids.isEmpty) return 0;
    final unique = ids.toSet().toList();
    for (var i = 0; i < unique.length; i += 500) {
      final batch = _db.batch();
      for (final id in unique.skip(i).take(500)) {
        batch.delete(_db.collection('store_car_models').doc(id));
      }
      await batch.commit();
    }
    await loadCarModels();
    notifyListeners();
    return unique.length;
  }

  Future<void> loadSections() async {
    try {
      final snap = await _db.collection('store_sections').orderBy('name').get();
      sections = snap.docs;
    } catch (_) {
      final snap = await _db.collection('store_sections').limit(500).get();
      sections = snap.docs;
    }
    notifyListeners();
  }

  /// يجلب كل مستندات مجموعة بالصفحات (بدون حدّ ثابت يقطع النتائج).
  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>>
      _paginateQueryDocs(
    Query<Map<String, dynamic>> base, {
    int pageSize = 500,
  }) async {
    final all = <QueryDocumentSnapshot<Map<String, dynamic>>>[];
    QueryDocumentSnapshot<Map<String, dynamic>>? last;
    while (true) {
      Query<Map<String, dynamic>> q = base.limit(pageSize);
      if (last != null) {
        q = q.startAfterDocument(last);
      }
      final snap = await q.get();
      if (snap.docs.isEmpty) break;
      all.addAll(snap.docs);
      last = snap.docs.last;
      if (snap.docs.length < pageSize) break;
    }
    return all;
  }

  Future<void> loadProducts() async {
    try {
      products = await _paginateQueryDocs(
        _db
            .collection('store_products')
            .orderBy('createdAt', descending: true),
      );
    } catch (_) {
      try {
        products = await _paginateQueryDocs(
          _db
              .collection('store_products')
              .orderBy(FieldPath.documentId),
        );
      } catch (_) {
        final snap = await _db.collection('store_products').get();
        products = snap.docs;
      }
    }
    notifyListeners();
  }

  Future<void> loadProductImports() async {
    try {
      final snap = await _db
          .collection('store_product_imports')
          .orderBy('createdAt', descending: true)
          .limit(200)
          .get();
      productImports = snap.docs;
    } catch (_) {
      final snap = await _db.collection('store_product_imports').limit(200).get();
      productImports = snap.docs;
    }
    notifyListeners();
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> productsForImport(
    String importId,
  ) {
    String? fileName;
    for (final doc in productImports) {
      if (doc.id == importId) {
        fileName = (doc.data()['fileName'] ?? '').toString();
        break;
      }
    }
    return products.where((d) {
      final m = d.data();
      if ((m['importId'] ?? '').toString() == importId) return true;
      if (fileName != null &&
          fileName.isNotEmpty &&
          (m['importFileName'] ?? '').toString() == fileName) {
        return true;
      }
      return false;
    }).toList();
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> manualProducts() {
    return products.where((d) {
      final id = (d.data()['importId'] ?? '').toString().trim();
      return id.isEmpty;
    }).toList();
  }

  Future<void> loadOrders() async {
    try {
      final snap = await _db
          .collection('store_orders')
          .orderBy('createdAt', descending: true)
          .limit(1000)
          .get();
      orders = snap.docs;
    } catch (_) {
      final snap = await _db.collection('store_orders').limit(1000).get();
      orders = snap.docs;
    }
    notifyListeners();
  }

  static bool _workshopLikeText(String value) {
    final t = value.toLowerCase();
    return t.contains('ورش') ||
        t.contains('ورشة') ||
        t.contains('صيانة') ||
        t.contains('خدمات') ||
        t.contains('workshop') ||
        t.contains('service');
  }

  Future<void> loadWorkshopDepartments() async {
    final snap = await _db.collection('departments').get();
    workshopDepartments = snap.docs.where((d) {
      final m = d.data();
      final ar = (m['DepartmentAr'] ?? '').toString();
      final id = (m['Department'] ?? '').toString();
      return _workshopLikeText(ar) || _workshopLikeText(id);
    }).toList()
      ..sort((a, b) => ((a.data()['DepartmentAr'] ?? '').toString())
          .compareTo((b.data()['DepartmentAr'] ?? '').toString()));
    notifyListeners();
  }

  Future<void> loadWorkshopPosts() async {
    final snap = await _db.collection(_coreItemsCollection).limit(1500).get();
    final allDocs = snap.docs;
    final workshopIds = workshopDepartments
        .map((d) => (d.data()['Department'] ?? '').toString())
        .where((e) => e.isNotEmpty)
        .toSet();
    _workshopDocSource.clear();
    final accepted = <QueryDocumentSnapshot<Map<String, dynamic>>>[];
    int excludedAsk = 0;
    int excludedNotWorkshop = 0;
    int opTagged = 0;
    int depTagged = 0;
    int textTagged = 0;
    int explicitWorkshopTagged = 0;
    final samples = <String>[];
    for (final d in allDocs) {
      final m = d.data();
      final dep = (m['DepartmentId'] ?? '').toString();
      final operation = (m['Operation'] ?? '').toString().trim().toLowerCase();
      final coreOrAsk = (m['CoreOrAsk'] ?? 'core').toString().toLowerCase();
      final isWorkshopFlag = m['IsWorkshop'] == true;
      if (coreOrAsk == 'ask') {
        excludedAsk++;
        continue;
      }
      final byOperation = operation == 'workshop_flow' || operation.contains('workshop');
      final byDepartment = dep == 'workshop_general' ||
          (workshopIds.isEmpty ? _workshopLikeText(dep) : workshopIds.contains(dep));
      final byText = _workshopLikeText((m['Title'] ?? '').toString()) ||
          _workshopLikeText((m['Description'] ?? '').toString());
      final isWorkshop = isWorkshopFlag || byOperation || byDepartment || byText;
      if (!isWorkshop) {
        excludedNotWorkshop++;
        if (samples.length < 10) {
          samples.add(
              'skip:${d.id} op=$operation dep=$dep action=${m['ActionBackOffice'] ?? ''}');
        }
        continue;
      }
      if (isWorkshopFlag) explicitWorkshopTagged++;
      if (byOperation) opTagged++;
      if (byDepartment) depTagged++;
      if (byText) textTagged++;
      _workshopDocSource[d.id] = d.reference.parent.id;
      accepted.add(d);
    }
    workshopPosts = accepted
      ..sort((a, b) {
        final ad = a.data();
        final bd = b.data();
        final aMs = _extractDateMs(ad);
        final bMs = _extractDateMs(bd);
        return bMs.compareTo(aMs);
      });
    workshopDiagnostics = <String, int>{
      'allDocs': allDocs.length,
      'workshopDepartments': workshopIds.length,
      'excludedAsk': excludedAsk,
      'excludedNotWorkshop': excludedNotWorkshop,
      'acceptedWorkshop': workshopPosts.length,
      'taggedByOperation': opTagged,
      'taggedByDepartment': depTagged,
      'taggedByText': textTagged,
      'taggedByIsWorkshop': explicitWorkshopTagged,
      'pendingCount': workshopPosts
          .where((d) => (d.data()['ActionBackOffice'] ?? 'pending').toString().toLowerCase() == 'pending')
          .length,
      'approvedCount': workshopPosts
          .where((d) => (d.data()['ActionBackOffice'] ?? '').toString().toLowerCase() == 'accept')
          .length,
      'rejectedCount': workshopPosts
          .where((d) => (d.data()['ActionBackOffice'] ?? '').toString().toLowerCase() == 'reject')
          .length,
    };
    workshopDiagnosticSamples = samples;
    notifyListeners();
  }

  int _extractDateMs(Map<String, dynamic> m) {
    final raw = m['DateCreated'] ?? m['DateUpdate'] ?? m['createdAt'];
    if (raw is Timestamp) return raw.millisecondsSinceEpoch;
    if (raw is DateTime) return raw.millisecondsSinceEpoch;
    if (raw is String && raw.trim().isNotEmpty) {
      final parsed = DateTime.tryParse(raw);
      if (parsed != null) return parsed.millisecondsSinceEpoch;
    }
    return 0;
  }

  String _resolveWorkshopCollection(String id) {
    return _workshopDocSource[id] ?? 'core_items';
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> get filteredWorkshopPosts {
    final search = workshopSearch.trim().toLowerCase();
    bool commonMatches(Map<String, dynamic> m) {
      final gov = (m['Governorate'] ?? '').toString();
      if (workshopGovernorateFilter != null &&
          workshopGovernorateFilter!.isNotEmpty &&
          gov != workshopGovernorateFilter) {
        return false;
      }
      if (search.isEmpty) return true;
      final text =
          '${m['Title'] ?? ''} ${m['Description'] ?? ''} ${m['UserName'] ?? ''} ${m['StoreName'] ?? ''} $gov'
              .toLowerCase();
      return text.contains(search);
    }

    bool isPending(Map<String, dynamic> m) {
      final action = (m['ActionBackOffice'] ?? '').toString().trim().toLowerCase();
      // أي ورشة لم تُقبل ولم تُرفض بعد تعتبر طلب جديد.
      return action.isEmpty || action == 'pending' || (action != 'accept' && action != 'reject');
    }

    return workshopPosts.where((d) => commonMatches(d.data()) && isPending(d.data())).toList();
  }

  void setWorkshopSearch(String value) {
    workshopSearch = value;
    notifyListeners();
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> get filteredApprovedWorkshopPosts {
    final search = workshopSearch.trim().toLowerCase();
    return workshopPosts.where((d) {
      final m = d.data();
      final action = (m['ActionBackOffice'] ?? '').toString().toLowerCase();
      if (action != 'accept') return false;
      final gov = (m['Governorate'] ?? '').toString();
      if (workshopGovernorateFilter != null &&
          workshopGovernorateFilter!.isNotEmpty &&
          gov != workshopGovernorateFilter) {
        return false;
      }
      if (search.isEmpty) return true;
      final text =
          '${m['Title'] ?? ''} ${m['Description'] ?? ''} ${m['UserName'] ?? ''} ${m['StoreName'] ?? ''} $gov'
              .toLowerCase();
      return text.contains(search);
    }).toList();
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> get filteredRejectedWorkshopPosts {
    final search = workshopSearch.trim().toLowerCase();
    return workshopPosts.where((d) {
      final m = d.data();
      final action = (m['ActionBackOffice'] ?? '').toString().toLowerCase();
      if (action != 'reject') return false;
      final gov = (m['Governorate'] ?? '').toString();
      if (workshopGovernorateFilter != null &&
          workshopGovernorateFilter!.isNotEmpty &&
          gov != workshopGovernorateFilter) {
        return false;
      }
      if (search.isEmpty) return true;
      final text =
          '${m['Title'] ?? ''} ${m['Description'] ?? ''} ${m['UserName'] ?? ''} ${m['StoreName'] ?? ''} $gov'
              .toLowerCase();
      return text.contains(search);
    }).toList();
  }

  void setWorkshopGovernorateFilter(String? value) {
    workshopGovernorateFilter = value;
    notifyListeners();
  }

  Future<void> updateWorkshopModeration({
    required String id,
    required String action,
    required String message,
  }) async {
    final trimmedAction = action.trim();
    final statusShow = trimmedAction == 'accept' ? 'online' : 'offline';
    await _db.collection(_resolveWorkshopCollection(id)).doc(id).update({
      'ActionBackOffice': trimmedAction,
      'ActionBOMessage': message.trim(),
      'Status_Show': statusShow,
      'IsBlockedByAdmin': false,
      'DateUpdate': DateTime.now().toIso8601String(),
    });
    await loadWorkshopPosts();
  }

  Future<void> blockWorkshop({
    required String id,
    String message = 'تم حظر الورشة من الإدارة',
  }) async {
    await _db.collection(_resolveWorkshopCollection(id)).doc(id).update({
      'ActionBackOffice': 'reject',
      'ActionBOMessage': message,
      'Status_Show': 'offline',
      'IsBlockedByAdmin': true,
      'DateUpdate': DateTime.now().toIso8601String(),
    });
    await loadWorkshopPosts();
  }

  Future<void> updateWorkshopInfo({
    required String id,
    required String title,
    required String description,
    required String departmentId,
    required String governorate,
    required String phone,
    required String address,
  }) async {
    await _db.collection(_resolveWorkshopCollection(id)).doc(id).update({
      'DepartmentId': departmentId.trim(),
      'Title': title.trim(),
      'Description': description.trim(),
      'Governorate': governorate.trim(),
      'Phone_Contact': phone.trim(),
      'Address_location': address.trim(),
      'DateUpdate': DateTime.now().toIso8601String(),
    });
    await loadWorkshopPosts();
  }

  Future<void> uploadWorkshopProfileImage(String id) async {
    final path = await _storageService.pickCompressAndUploadImage(
      folder: 'uploads/workshops/profile',
    );
    if (path == null || path.isEmpty) return;
    final meta = <String, dynamic>{
      'id': '',
      'Index': 0,
      'filename': path,
      'filesize': 0,
      'filetypa': 'image',
      'mime': 'image/jpeg',
    };
    await _db.collection(_resolveWorkshopCollection(id)).doc(id).update({
      'StoreImgLogo': meta,
      'UserImg': meta,
      'DateUpdate': DateTime.now().toIso8601String(),
    });
    await loadWorkshopPosts();
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> get filteredProducts {
    if (productSearch.trim().isEmpty) return products;
    final q = productSearch.toLowerCase();
    return products.where((d) {
      final m = d.data();
      final productName = (m['productName'] ?? '').toString().toLowerCase();
      final brandName = (m['brandName'] ?? '').toString().toLowerCase();
      final category = (m['category'] ?? '').toString().toLowerCase();
      return productName.contains(q) || brandName.contains(q) || category.contains(q);
    }).toList();
  }

  void setProductSearch(String value) {
    productSearch = value;
    notifyListeners();
  }

  Future<void> createBanner({
    required int index,
  }) async {
    final path = await _storageService.pickCompressAndUploadImage(folder: 'uploads/banners');
    if (path == null) return;
    await _db.collection('banners').add({
      'imageUrl': path,
      'Index': index,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await loadBanners();
  }

  Future<void> deleteBanner(String id) async {
    await _db.collection('banners').doc(id).delete();
    await loadBanners();
  }

  Future<void> createCarTradeBanner({
    required int index,
  }) async {
    final path = await _storageService.pickCompressAndUploadImage(folder: 'uploads/car_trade_banners');
    if (path == null) return;
    await _db.collection('car_trade_banners').add({
      'imageUrl': path,
      'Index': index,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await loadCarTradeBanners();
  }

  Future<void> deleteCarTradeBanner(String id) async {
    await _db.collection('car_trade_banners').doc(id).delete();
    await loadCarTradeBanners();
  }

  Future<void> createBrand(String name) async {
    final path = await _storageService.pickCompressAndUploadImage(folder: 'uploads/brands');
    await _db.collection('store_brands').add({
      'name': name,
      'logoUrl': path ?? '',
      'createdAt': FieldValue.serverTimestamp(),
    });
    await loadBrands();
  }

  Future<bool> replaceBrandLogo(String id) async {
    final path = await _storageService.pickCompressAndUploadImage(
      folder: 'uploads/brands',
    );
    if (path == null || path.isEmpty) return false;
    await _db.collection('store_brands').doc(id).update({
      'logoUrl': path,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await loadBrands();
    return true;
  }

  static String _normCatalogKey(String value) =>
      value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  String? _findBrandName(String fromExcel) {
    final key = _normCatalogKey(fromExcel);
    if (key.isEmpty) return null;
    for (final d in brands) {
      final n = (d.data()['name'] ?? '').toString().trim();
      if (_normCatalogKey(n) == key) return n;
    }
    return null;
  }

  String? _findCategoryName(String fromExcel) {
    final key = _normCatalogKey(fromExcel);
    if (key.isEmpty) return null;
    for (final d in categories) {
      final n = (d.data()['name'] ?? '').toString().trim();
      if (_normCatalogKey(n) == key) return n;
    }
    return null;
  }

  String? _findCarTypeName(String fromExcel) {
    final key = _normCatalogKey(fromExcel);
    if (key.isEmpty) return null;
    for (final d in carTypes) {
      final n = (d.data()['name'] ?? '').toString().trim();
      if (_normCatalogKey(n) == key) return n;
    }
    return null;
  }

  bool _carModelTripleExists({
    required String carTypeName,
    required String modelName,
    required String year,
  }) {
    final t = _normCatalogKey(carTypeName);
    final m = _normCatalogKey(modelName);
    final y = _normCatalogKey(year);
    return carModels.any((d) {
      final data = d.data();
      return _normCatalogKey((data['carTypeName'] ?? '').toString()) == t &&
          _normCatalogKey((data['modelName'] ?? '').toString()) == m &&
          _normCatalogKey((data['year'] ?? '').toString()) == y;
    });
  }

  Future<void> ensureBrandByName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    if (_findBrandName(trimmed) != null) return;
    await _db.collection('store_brands').add({
      'name': trimmed,
      'logoUrl': '',
      'createdAt': FieldValue.serverTimestamp(),
    });
    await loadBrands();
  }

  Future<void> ensureCategoryByName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    if (_findCategoryName(trimmed) != null) return;
    await _db.collection('store_categories').add({
      'name': trimmed,
      'imageUrl': '',
      'createdAt': FieldValue.serverTimestamp(),
    });
    await loadCategories();
  }

  Future<String?> ensureCarTypeByName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return null;
    final existing = _findCarTypeName(trimmed);
    if (existing != null) {
      for (final d in carTypes) {
        if ((d.data()['name'] ?? '').toString().trim() == existing) {
          return d.id;
        }
      }
    }
    final ref = await _db.collection('store_car_types').add({
      'name': trimmed,
      'logoUrl': '',
      'createdAt': FieldValue.serverTimestamp(),
    });
    await loadCarTypes();
    return ref.id;
  }

  Future<void> ensureCarModelEntry({
    required String carTypeName,
    required String modelName,
    required String year,
  }) async {
    final type = carTypeName.trim();
    final model = modelName.trim();
    final yr = year.trim();
    if (type.isEmpty || model.isEmpty || yr.isEmpty) return;
    if (_carModelTripleExists(
      carTypeName: type,
      modelName: model,
      year: yr,
    )) {
      return;
    }
    final carTypeId = await ensureCarTypeByName(type);
    if (carTypeId == null || carTypeId.isEmpty) return;
    final resolvedType = _findCarTypeName(type) ?? type;
    await _db.collection('store_car_models').add({
      'carTypeId': carTypeId,
      'carTypeName': resolvedType,
      'modelName': model,
      'year': yr,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await loadCarModels();
  }

  List<String> _yearsFromBulkRow(BulkProductRow row) => row.yearsList;

  String _bulkRowModelName(BulkProductRow row) {
    final model = row.carModelName.trim();
    if (model.isNotEmpty) return model;
    final brand = row.brandName.trim();
    if (brand.isNotEmpty) return brand;
    return 'عام';
  }

  String _bulkRowCarType(BulkProductRow row) {
    final type = row.carType.trim();
    return type.isNotEmpty ? type : 'عام';
  }

  Future<void> _ensureCatalogForProductCarFields({
    required String carType,
    required String carModelName,
    required String carYear,
  }) async {
    final types = splitSlashFieldValues(carType);
    final models = splitSlashFieldValues(carModelName);
    final typeList = types.isEmpty ? [carType.trim()] : types;
    final modelList = models.isEmpty ? [carModelName.trim()] : models;

    final years = carYear
        .split(RegExp(r'[,،]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    if (years.isEmpty && carYear.trim().isNotEmpty) {
      years.add(carYear.trim());
    }
    if (years.isEmpty) return;

    for (final ct in typeList) {
      if (ct.isEmpty) continue;
      await ensureCarTypeByName(ct);
      for (final model in modelList) {
        if (model.isEmpty) continue;
        for (final year in years) {
          await ensureCarModelEntry(
            carTypeName: ct,
            modelName: model,
            year: year,
          );
        }
      }
    }
    await loadCarTypes();
    await loadCarModels();
  }

  Future<void> ensureCatalogFromBulkRows(List<BulkProductRow> rows) async {
    await loadBrands();
    await loadCategories();
    await loadCarTypes();
    await loadCarModels();

    final brandSet = rows.map((r) => r.brandName.trim()).where((s) => s.isNotEmpty);
    final categorySet = <String>{};
    final carTypeSet = <String>{};
    for (final r in rows) {
      for (final cat in splitPlusFieldValues(r.category)) {
        if (cat.isNotEmpty) categorySet.add(cat);
      }
      for (final type in splitSlashFieldValues(_bulkRowCarType(r))) {
        if (type.isNotEmpty) carTypeSet.add(type);
      }
    }

    for (final name in brandSet) {
      await ensureBrandByName(name);
    }
    for (final name in categorySet) {
      await ensureCategoryByName(name);
    }
    for (final name in carTypeSet) {
      await ensureCarTypeByName(name);
    }
    for (final r in rows) {
      final carTypes = splitSlashFieldValues(_bulkRowCarType(r));
      final models = splitSlashFieldValues(_bulkRowModelName(r));
      final typeList = carTypes.isEmpty ? [_bulkRowCarType(r)] : carTypes;
      final modelList = models.isEmpty ? [_bulkRowModelName(r)] : models;
      for (final carType in typeList) {
        for (final model in modelList) {
          for (final year in _yearsFromBulkRow(r)) {
            await ensureCarModelEntry(
              carTypeName: carType,
              modelName: model,
              year: year,
            );
          }
        }
      }
    }

    await loadBrands();
    await loadCategories();
    await loadCarTypes();
    await loadCarModels();
    notifyListeners();
  }

  String _resolvedBrandForProduct(String fromExcel) =>
      _findBrandName(fromExcel) ?? fromExcel.trim();

  String _resolvedCategoryForProduct(String fromExcel) =>
      _findCategoryName(fromExcel) ?? fromExcel.trim();

  String _resolvedCarTypeForProduct(String fromExcel) =>
      _findCarTypeName(fromExcel) ?? fromExcel.trim();

  Future<void> deleteBrand(String id) async {
    await _db.collection('store_brands').doc(id).delete();
    await loadBrands();
  }

  Future<bool> createCategory(String name) async {
    final path = await _storageService.pickCompressAndUploadImage(folder: 'uploads/categories');
    if (path == null || path.isEmpty) return false;
    await _db.collection('store_categories').add({
      'name': name,
      'imageUrl': path,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await loadCategories();
    return true;
  }

  Future<void> updateCategory(String id, String name) async {
    await _db.collection('store_categories').doc(id).update({'name': name});
    await loadCategories();
  }

  Future<bool> replaceCategoryImage(String id) async {
    final path = await _storageService.pickCompressAndUploadImage(
      folder: 'uploads/categories',
    );
    if (path == null || path.isEmpty) return false;
    await _db.collection('store_categories').doc(id).update({
      'imageUrl': path,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await loadCategories();
    return true;
  }

  Future<void> deleteCategory(String id) async {
    await _db.collection('store_categories').doc(id).delete();
    await loadCategories();
  }

  Future<void> createSection(String name) async {
    await _db.collection('store_sections').add({
      'name': name,
      'createdAt': FieldValue.serverTimestamp(),
      'enabled': true,
    });
    await loadSections();
  }

  Future<void> updateProduct({
    required String id,
    required num? price,
    required String description,
    required String brandName,
    required int quantity,
    required String whatsappPhone,
    bool? isFeatured,
    String? sectionName,
  }) async {
    final data = <String, dynamic>{
      'price': price,
      'description': description,
      'brandName': brandName,
      'quantity': quantity,
      'whatsappPhone': whatsappPhone,
      'updatedAt': FieldValue.serverTimestamp(),
    };
    if (isFeatured != null) data['isFeatured'] = isFeatured;
    if (sectionName != null) data['sectionName'] = sectionName;
    await _db.collection('store_products').doc(id).update(data);
    await loadProducts();
  }

  Future<void> createProduct({
    required String productName,
    required String description,
    required num? price,
    required String brandName,
    required int quantity,
    required String whatsappPhone,
    required String category,
    required String carType,
    required String carModelName,
    required String carYear,
    required bool isFeatured,
    String? sectionName,
  }) async {
    final images = await _storageService.pickCompressAndUploadImages(
      folder: 'uploads/products',
      maxFiles: 3,
    );
    final primaryImage = images.isNotEmpty ? images.first : '';
    await _db.collection('store_products').add({
      'productName': productName,
      'description': description,
      'price': price,
      'brandName': brandName,
      'quantity': quantity,
      'whatsappPhone': whatsappPhone,
      'category': category,
      'carType': carType,
      'carModelName': carModelName,
      'carYear': carYear,
      'carModelYear': '$carModelName - $carYear',
      'isFeatured': isFeatured,
      'showInDiscountSlider': false,
      'sectionName': sectionName ?? '',
      'imageUrl': primaryImage,
      'imageUrls': images,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await _ensureCatalogForProductCarFields(
      carType: carType,
      carModelName: carModelName,
      carYear: carYear,
    );
    await loadProducts();
    await loadStats();
  }

  Future<void> replaceProductImages(String id) async {
    final images = await _storageService.pickCompressAndUploadImages(
      folder: 'uploads/products',
      maxFiles: 3,
    );
    if (images.isEmpty) return;
    await _db.collection('store_products').doc(id).update({
      'imageUrl': images.first,
      'imageUrls': images,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await loadProducts();
  }

  Future<void> deleteProduct(String id) async {
    await _db.collection('store_products').doc(id).delete();
    await loadProducts();
    await loadProductImports();
    await loadStats();
  }

  /// يحذف سجل رفع Excel وجميع منتجاته من Firestore.
  Future<int> deleteProductImportBatch(String importId) async {
    String? fileName;
    final importDoc =
        await _db.collection('store_product_imports').doc(importId).get();
    if (importDoc.exists) {
      fileName = (importDoc.data()?['fileName'] ?? '').toString().trim();
    }

    final productIds = <String>{};
    final byImportId = await _db
        .collection('store_products')
        .where('importId', isEqualTo: importId)
        .get();
    for (final d in byImportId.docs) {
      productIds.add(d.id);
    }

    if (fileName != null && fileName.isNotEmpty) {
      final byFileName = await _db
          .collection('store_products')
          .where('importFileName', isEqualTo: fileName)
          .get();
      for (final d in byFileName.docs) {
        productIds.add(d.id);
      }
    }

    final idList = productIds.toList();
    for (var i = 0; i < idList.length; i += 500) {
      final batch = _db.batch();
      for (final id in idList.skip(i).take(500)) {
        batch.delete(_db.collection('store_products').doc(id));
      }
      await batch.commit();
    }

    await _db.collection('store_product_imports').doc(importId).delete();

    await loadProducts();
    await loadProductImports();
    await loadStats();
    notifyListeners();
    return idList.length;
  }

  Future<void> updateStoreProduct({
    required String id,
    required String productName,
    required String materialNumber,
    required String description,
    required String brandName,
    required String category,
    required String carType,
    required String carModelName,
    required String carYear,
    required num? listPrice,
    required num? discountPrice,
    required int quantity,
    required String whatsappPhone,
    String? origin,
    String? warranty,
    String? yearRange,
  }) async {
    final hasDiscount = listPrice != null &&
        discountPrice != null &&
        listPrice != discountPrice;

    final model = carModelName.trim();
    final years = carYear.trim();
    String carModelYear;
    if (model.isNotEmpty && years.isNotEmpty) {
      carModelYear = '$model - $years';
    } else if (years.isNotEmpty) {
      carModelYear = years;
    } else {
      carModelYear = model;
    }

    final data = <String, dynamic>{
      'productName': productName.trim(),
      'materialNumber': materialNumber.trim(),
      'description': description.trim(),
      'brandName': brandName.trim(),
      'category': category.trim(),
      'carType': carType.trim(),
      'carModelName': model,
      'carYear': years,
      'carModelYear': carModelYear,
      'yearRange': (yearRange ?? '').trim(),
      'quantity': quantity,
      'whatsappPhone': whatsappPhone.trim(),
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (hasDiscount) {
      data['price'] = discountPrice;
      data['oldPrice'] = listPrice;
      data['showInDiscountSlider'] = true;
    } else {
      data['price'] = listPrice ?? discountPrice;
      data['oldPrice'] = FieldValue.delete();
      data['showInDiscountSlider'] = false;
    }

    if (listPrice != null) {
      data['excelListPrice'] = listPrice;
    } else {
      data['excelListPrice'] = FieldValue.delete();
    }
    if (discountPrice != null &&
        listPrice != null &&
        discountPrice != listPrice) {
      data['excelDiscountPrice'] = discountPrice;
    } else {
      data['excelDiscountPrice'] = FieldValue.delete();
    }

    final originTrim = origin?.trim() ?? '';
    if (originTrim.isNotEmpty) {
      data['origin'] = originTrim;
    } else {
      data['origin'] = FieldValue.delete();
    }

    final warrantyTrim = warranty?.trim() ?? '';
    if (warrantyTrim.isNotEmpty) {
      data['warranty'] = warrantyTrim;
    } else {
      data['warranty'] = FieldValue.delete();
    }

    await _db.collection('store_products').doc(id).update(data);
    await _ensureCatalogForProductCarFields(
      carType: carType,
      carModelName: carModelName,
      carYear: years,
    );
    await loadProducts();
  }

  Future<void> replaceProductImage(String id) async {
    final path = await _storageService.pickCompressAndUploadImage(folder: 'uploads/products');
    if (path == null) return;
    await _db.collection('store_products').doc(id).update({
      'imageUrl': path,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await loadProducts();
  }

  Future<void> setProductDiscountSlider({
    required String id,
    required bool showInDiscountSlider,
  }) async {
    final data = <String, dynamic>{
      'showInDiscountSlider': showInDiscountSlider,
      'updatedAt': FieldValue.serverTimestamp(),
    };
    if (!showInDiscountSlider) {
      data['oldPrice'] = FieldValue.delete();
    }
    await _db.collection('store_products').doc(id).update(data);
    await loadProducts();
  }

  Future<void> updateProductOldPrice({
    required String id,
    required num? oldPrice,
  }) async {
    await _db.collection('store_products').doc(id).update({
      'oldPrice': oldPrice == null ? FieldValue.delete() : oldPrice,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await loadProducts();
  }

  Future<int> applyPercentageDiscountToProducts({
    required List<String> productIds,
    required num percent,
  }) async {
    if (productIds.isEmpty || percent <= 0 || percent >= 100) return 0;

    var applied = 0;
    final factor = (100 - percent) / 100;

    for (final id in productIds) {
      try {
        final snap = await _db.collection('store_products').doc(id).get();
        if (!snap.exists) continue;
        final m = snap.data() ?? {};
        final base = productBaseListPrice(m);
        if (base == null || base <= 0) continue;

        final newPrice = (base * factor).round();
        await _db.collection('store_products').doc(id).update({
          'price': newPrice,
          'oldPrice': base,
          'excelListPrice': base,
          'excelDiscountPrice': newPrice,
          'discountPercent': percent,
          'showInDiscountSlider': true,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        applied++;
      } catch (_) {
        // continue with next product
      }
    }

    await loadProducts();
    return applied;
  }

  static num? productBaseListPrice(Map<String, dynamic> m) {
    num? pick(dynamic v) {
      if (v is num) return v;
      if (v is String) {
        final t = v.replaceAll(',', '').trim();
        if (t.isEmpty) return null;
        return num.tryParse(t);
      }
      return null;
    }
    return pick(m['excelListPrice']) ?? pick(m['oldPrice']) ?? pick(m['price']);
  }

  BulkImportValidationResult validateBulkProductImport({
    required Uint8List excelBytes,
    required String excelFileName,
    required List<BulkImportImageFile> imageFiles,
  }) {
    return ProductBulkImportService.validate(
      excelBytes: excelBytes,
      excelFileName: excelFileName,
      imageFiles: imageFiles,
    );
  }

  Future<BulkImportUploadResult> uploadValidatedBulkProducts({
    required BulkImportValidationResult validation,
    required String excelFileName,
    int quantity = 0,
    void Function(int current, int total)? onProgress,
  }) async {
    final errors = <String>[];
    var success = 0;
    var failed = 0;
    final rows = validation.rows;
    final total = rows.length;

    await ensureCatalogFromBulkRows(rows);

    final importRef = await _db.collection('store_product_imports').add({
      'fileName': excelFileName.trim(),
      'productCount': 0,
      'createdAt': FieldValue.serverTimestamp(),
    });
    final importId = importRef.id;

    for (var i = 0; i < rows.length; i++) {
      final row = rows[i];
      onProgress?.call(i + 1, total);
      try {
        final img = validation.imageBySequence[row.sequence];
        if (img == null) {
          failed++;
          errors.add('تسلسل ${row.sequence}: صورة مفقودة');
          continue;
        }
        final brand = _resolvedBrandForProduct(row.brandName);
        final category = row.category.trim();
        final carType =
            row.carType.trim().isEmpty ? 'عام' : row.carType.trim();
        final carModel = _bulkRowModelName(row);
        final carYear = row.carYears.trim();

        final path = await _storageService.compressAndUploadImageBytes(
          img.bytes,
          folder: 'uploads/products',
        );

        final productData = <String, dynamic>{
          'productName': row.displayName,
          'materialNumber': row.materialNumber,
          'description': row.description,
          'price': row.salePrice,
          'brandName': brand,
          'quantity': quantity,
          'category': category,
          'carType': carType,
          'carModelName': carModel,
          'carYear': carYear,
          'carModelYear': row.carModelYearLabel,
          'isFeatured': false,
          'showInDiscountSlider': false,
          'sectionName': '',
          'imageUrl': path,
          'imageUrls': [path],
          'importId': importId,
          'importFileName': excelFileName.trim(),
          'importSequence': row.sequence,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        };
        if (row.origin.trim().isNotEmpty) {
          productData['origin'] = row.origin.trim();
        }
        if (row.warranty.trim().isNotEmpty) {
          productData['warranty'] = row.warranty.trim();
        }
        if (row.listPrice != null) {
          productData['excelListPrice'] = row.listPrice;
        }
        await _db.collection('store_products').add(productData);
        success++;
      } catch (e) {
        failed++;
        errors.add('تسلسل ${row.sequence}: $e');
      }
    }

    await importRef.update({'productCount': success});
    await loadProducts();
    await loadProductImports();
    await loadStats();
    return BulkImportUploadResult(
      successCount: success,
      failedCount: failed,
      errors: errors,
    );
  }

  Future<void> updateOrderStatus({
    required String orderId,
    required String status,
  }) async {
    await _db.collection('store_orders').doc(orderId).update({
      'status': status,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await loadOrders();
    await loadStats();
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> appUsers = [];
  bool usersLoading = false;
  String usersSearch = '';

  static String get _usersCollection => FirebaseSchema.users;

  Future<void> loadAppUsers() async {
    usersLoading = true;
    notifyListeners();
    try {
      final snap = await _db.collection(_usersCollection).limit(2000).get();
      final docs = snap.docs.toList();
      docs.sort((a, b) {
        final ka = _userActivitySortKey(a.data());
        final kb = _userActivitySortKey(b.data());
        return kb.compareTo(ka);
      });
      appUsers = docs;
    } catch (e) {
      debugPrint('loadAppUsers failed: $e');
      appUsers = [];
    } finally {
      usersLoading = false;
      notifyListeners();
    }
  }

  String _userActivitySortKey(Map<String, dynamic> data) {
    final last = data['lastchangesession'];
    if (last is Timestamp) {
      return last.toDate().toIso8601String();
    }
    final created = data['created'];
    if (created is Timestamp) {
      return created.toDate().toIso8601String();
    }
    return (last ?? created ?? '').toString();
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> filteredAppUsers({
    bool? bannedOnly,
  }) {
    final q = usersSearch.trim().toLowerCase();
    return appUsers.where((d) {
      final m = d.data();
      final locked = m['isLock'] == true;
      if (bannedOnly == true && !locked) return false;
      if (bannedOnly == false && locked) return false;
      if (q.isEmpty) return true;
      final hay = [
        d.id,
        m['NameUser'],
        m['MobileUser'],
        m['EmailUser'],
        m['role'],
        m['RegionCode'],
        m['FullAddress'],
        m['StoreName'],
        m['GenderUser'],
        m['platformStr'],
      ].join(' ').toLowerCase();
      return hay.contains(q);
    }).toList();
  }

  Future<void> updateAppUser({
    required String id,
    required Map<String, dynamic> fields,
  }) async {
    final payload = Map<String, dynamic>.from(fields);
    payload['lastchangesession'] = DateTime.now().toIso8601String();
    await _db.collection(_usersCollection).doc(id).set(
          payload,
          SetOptions(merge: true),
        );
    await loadAppUsers();
  }

  Future<void> deleteAppUser(String id) async {
    await _db.collection(_usersCollection).doc(id).delete();
    await loadAppUsers();
  }

  Future<void> setAppUserBanned({
    required String id,
    required bool banned,
  }) async {
    await _db.collection(_usersCollection).doc(id).set(
      {
        'isLock': banned,
        'StatusFromAdmin': banned ? 1 : 0,
        'lastchangesession': DateTime.now().toIso8601String(),
      },
      SetOptions(merge: true),
    );
    await loadAppUsers();
  }

  static String appUserAvatarUrl(Map<String, dynamic> data) {
    final av = data['urlImageAvatar'];
    if (av is! Map) return '';
    final raw = (av['filename'] ?? av['url'] ?? '').toString().trim();
    if (raw.isEmpty) return '';
    if (raw.startsWith('http://') || raw.startsWith('https://')) return raw;
    return firebaseUploadPublicUrl(raw);
  }

  static String formatUserTimestamp(dynamic value) {
    if (value == null) return '';
    if (value is Timestamp) {
      final d = value.toDate();
      return '${d.year}/${d.month}/${d.day} ${d.hour}:${d.minute.toString().padLeft(2, '0')}';
    }
    final text = value.toString().trim();
    if (text.isEmpty) return '';
    final parsed = DateTime.tryParse(text);
    if (parsed == null) return text;
    return '${parsed.year}/${parsed.month}/${parsed.day} ${parsed.hour}:${parsed.minute.toString().padLeft(2, '0')}';
  }

  // ——— اسأل جحا ———

  static const List<String> _askMessageCollections = [
    'ConvMessageModel',
    'conversation_messages',
  ];

  List<AdminAskJuhaQuestion> askJuhaQuestions = [];
  Map<String, List<AdminAskJuhaReply>> askJuhaReplies = {};
  bool askJuhaLoading = false;
  String askJuhaSearch = '';

  Future<void> loadAskJuhaQuestions() async {
    askJuhaLoading = true;
    notifyListeners();
    try {
      final snap = await _db
          .collection(_coreItemsCollection)
          .where('CoreOrAsk', isEqualTo: 'ask')
          .limit(500)
          .get();

      final byId = <String, AdminAskJuhaQuestion>{};
      for (final d in snap.docs) {
        byId[d.id] = AdminAskJuhaQuestion(
          id: d.id,
          collection: d.reference.parent.id,
          data: d.data(),
        );
      }

      final list = byId.values.toList()
        ..sort((a, b) => b.sortKey.compareTo(a.sortKey));
      askJuhaQuestions = list;
      await _loadAskJuhaReplies(list.map((e) => e.id).toList());
    } catch (e) {
      debugPrint('loadAskJuhaQuestions failed: $e');
      askJuhaQuestions = [];
      askJuhaReplies = {};
    } finally {
      askJuhaLoading = false;
      notifyListeners();
    }
  }

  Future<void> _loadAskJuhaReplies(List<String> coreIds) async {
    final idSet = coreIds.toSet();
    final grouped = <String, List<AdminAskJuhaReply>>{
      for (final id in coreIds) id: <AdminAskJuhaReply>[],
    };
    if (idSet.isEmpty) {
      askJuhaReplies = grouped;
      return;
    }

    try {
      final snaps = await Future.wait(
        _askMessageCollections
            .map((c) => _db.collection(c).limit(800).get())
            .toList(),
      );

      for (var si = 0; si < snaps.length; si++) {
        final snap = snaps[si];
        final collection = _askMessageCollections[si];
        for (final d in snap.docs) {
          final coreId = (d.data()['CoreId'] ?? '').toString();
          if (!idSet.contains(coreId)) continue;
          final content = (d.data()['msg_Content'] ?? '').toString().trim();
          if (content.isEmpty) continue;
          grouped[coreId]!.add(
            AdminAskJuhaReply(
              id: d.id,
              collection: collection,
              coreId: coreId,
              senderId: (d.data()['SenderID'] ?? '').toString(),
              content: content,
              timestamp: formatUserTimestamp(d.data()['msg_timestampe']),
              kind: AdminAskReplyKind.message,
            ),
          );
        }
      }
    } catch (e) {
      debugPrint('_loadAskJuhaReplies failed: $e');
    }

    for (final q in askJuhaQuestions) {
      final reply = (q.data['ActionBOMessage'] ?? '').toString().trim();
      if (reply.isEmpty) continue;
      final how = (q.data['Close_From_How'] ?? '').toString().trim();
      if (how != 'answered_by_workshop') continue;
      grouped[q.id]!.insert(
        0,
        AdminAskJuhaReply(
          id: '${q.id}_workshop',
          collection: q.collection,
          coreId: q.id,
          senderId: (q.data['ColserUSer'] ?? '').toString(),
          content: reply,
          timestamp: formatUserTimestamp(
            q.data['DateUpdate'] ?? q.data['DateCreated'],
          ),
          kind: AdminAskReplyKind.workshop,
        ),
      );
    }

    for (final entry in grouped.entries) {
      entry.value.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    }
    askJuhaReplies = grouped;
  }

  List<AdminAskJuhaQuestion> filteredAskJuhaQuestions() {
    final q = askJuhaSearch.trim().toLowerCase();
    if (q.isEmpty) return askJuhaQuestions;
    return askJuhaQuestions.where((item) {
      final m = item.data;
      final hay = [
        item.id,
        m['Title'],
        m['Description'],
        m['UserName'],
        m['UserId'],
        m['StoreName'],
        m['ActionBOMessage'],
        m['DepartmentId'],
      ].join(' ').toLowerCase();
      return hay.contains(q);
    }).toList();
  }

  Future<void> updateAskJuhaQuestion({
    required String id,
    required String collection,
    required String title,
    required String description,
  }) async {
    await _db.collection(collection).doc(id).set(
      {
        'Title': title.trim(),
        'Description': description.trim(),
        'DateUpdate': DateTime.now().toIso8601String(),
      },
      SetOptions(merge: true),
    );
    await loadAskJuhaQuestions();
  }

  Future<void> updateAskJuhaWorkshopReply({
    required String id,
    required String collection,
    required String replyText,
  }) async {
    await _db.collection(collection).doc(id).set(
      {
        'ActionBOMessage': replyText.trim(),
        'Close_From_How': 'answered_by_workshop',
        'DateUpdate': DateTime.now().toIso8601String(),
      },
      SetOptions(merge: true),
    );
    await loadAskJuhaQuestions();
  }

  Future<void> updateAskJuhaMessageReply({
    required String id,
    required String collection,
    required String content,
  }) async {
    await _db.collection(collection).doc(id).set(
      {'msg_Content': content.trim()},
      SetOptions(merge: true),
    );
    await loadAskJuhaQuestions();
  }

  Future<void> deleteAskJuhaQuestion({
    required String id,
    required String collection,
  }) async {
    await _db.collection(collection).doc(id).delete();
    for (final msgCol in _askMessageCollections) {
      final msgs =
          await _db.collection(msgCol).where('CoreId', isEqualTo: id).get();
      if (msgs.docs.isEmpty) continue;
      for (var i = 0; i < msgs.docs.length; i += 500) {
        final batch = _db.batch();
        for (final d in msgs.docs.skip(i).take(500)) {
          batch.delete(d.reference);
        }
        await batch.commit();
      }
    }
    await loadAskJuhaQuestions();
  }

  Future<void> deleteAskJuhaReply(AdminAskJuhaReply reply) async {
    if (reply.kind == AdminAskReplyKind.workshop) {
      await _db.collection(reply.collection).doc(reply.coreId).set(
        {
          'ActionBOMessage': '',
          'Close_From_How': '',
          'ColserUSer': '',
          'DateUpdate': DateTime.now().toIso8601String(),
        },
        SetOptions(merge: true),
      );
    } else {
      await _db.collection(reply.collection).doc(reply.id).delete();
    }
    await loadAskJuhaQuestions();
  }

  // ——— منشورات الورش (workshop_posts) ———

  List<WorkshopPostItem> workshopOwnerPosts = [];
  bool workshopOwnerPostsLoading = false;
  String workshopOwnerPostsSearch = '';

  Future<void> loadWorkshopOwnerPosts() async {
    workshopOwnerPostsLoading = true;
    notifyListeners();
    try {
      workshopOwnerPosts =
          await WorkshopPostsRepository().fetchPosts(limit: 300);
    } catch (e) {
      debugPrint('loadWorkshopOwnerPosts failed: $e');
      workshopOwnerPosts = [];
    } finally {
      workshopOwnerPostsLoading = false;
      notifyListeners();
    }
  }

  List<WorkshopPostItem> get filteredWorkshopOwnerPosts {
    final q = workshopOwnerPostsSearch.trim().toLowerCase();
    if (q.isEmpty) return workshopOwnerPosts;
    return workshopOwnerPosts.where((p) {
      final hay = [
        p.workshopName,
        p.workshopOwnerName,
        p.description,
        p.workshopOwnerId,
      ].join(' ').toLowerCase();
      return hay.contains(q);
    }).toList();
  }

  Future<void> deleteWorkshopOwnerPost(String postId) async {
    if (postId.trim().isEmpty) return;
    await WorkshopPostsRepository().deletePost(postId);
    await loadWorkshopOwnerPosts();
  }
}

enum AdminAskReplyKind { message, workshop }

class AdminAskJuhaQuestion {
  final String id;
  final String collection;
  final Map<String, dynamic> data;

  const AdminAskJuhaQuestion({
    required this.id,
    required this.collection,
    required this.data,
  });

  String get sortKey {
    final raw = data['DateCreated'] ?? data['DateUpdate'] ?? data['createdAt'];
    if (raw is Timestamp) return raw.toDate().toIso8601String();
    return raw?.toString() ?? '';
  }

  String get title => (data['Title'] ?? '').toString();
  String get description => (data['Description'] ?? '').toString();
  String get userId => (data['UserId'] ?? '').toString();
  String get userName => (data['UserName'] ?? '').toString();
  String get actionBackOffice =>
      (data['ActionBackOffice'] ?? 'pending').toString();
}

class AdminAskJuhaReply {
  final String id;
  final String collection;
  final String coreId;
  final String senderId;
  final String content;
  final String timestamp;
  final AdminAskReplyKind kind;

  const AdminAskJuhaReply({
    required this.id,
    required this.collection,
    required this.coreId,
    required this.senderId,
    required this.content,
    required this.timestamp,
    required this.kind,
  });
}
