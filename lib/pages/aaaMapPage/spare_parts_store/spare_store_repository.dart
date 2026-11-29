import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/ramiwork/spare_store_field_values.dart';

class SpareStoreRepository {
  static const String _productsCollection = 'store_products';
  static const String _bannersCollection = 'banners';
  static const String _categoriesCollection = 'store_categories';
  static const String _subCategoriesCollection = 'store_subcategories';
  static const String _carTypesCollection = 'store_car_types';
  static const String _carMarksCollection = 'car_marks';
  static const String _carModelsCollection = 'store_car_models';
  static const String _brandsCollection = 'store_brands';
  static const String _offersCollection = 'store_offers';

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  List<StoreProductItem>? _productNamePoolCache;
  DateTime? _productNamePoolCachedAt;
  static const Duration _productNamePoolTtl = Duration(minutes: 5);
  static const int _productsPageSize = 500;
  /// حد عرض عالٍ عند التصفح المفلتر حتى لا تُقطع نتائج آلاف المنتجات.
  static const int _scopedResultsLimit = 10000;

  Future<List<StoreBannerItem>> fetchBanners() async {
    final snap = await _db
        .collection(_bannersCollection)
        .orderBy('Index', descending: false)
        .limit(10)
        .get();

    return snap.docs
        .map((d) => StoreBannerItem(
              id: d.id,
              imageUrl: _resolveImageFromMap(d.data()),
            ))
        .where((e) => e.imageUrl.isNotEmpty)
        .toList();
  }

  Future<List<StoreOfferItem>> fetchVisibleOffers() async {
    QuerySnapshot<Map<String, dynamic>> snap;
    try {
      snap = await _db
          .collection(_offersCollection)
          .orderBy('sortOrder')
          .limit(80)
          .get();
    } catch (_) {
      snap = await _db.collection(_offersCollection).limit(80).get();
    }
    final items = snap.docs.map(_mapOffer).where((e) => e.isVisible).toList();
    items.sort((a, b) {
      final c = a.sortOrder.compareTo(b.sortOrder);
      if (c != 0) return c;
      return a.displayTitle.compareTo(b.displayTitle);
    });
    return items;
  }

  StoreOfferItem _mapOffer(QueryDocumentSnapshot<Map<String, dynamic>> d) {
    final m = d.data();
    final rawPrice = m['price'];
    num? price;
    if (rawPrice is num) {
      price = rawPrice;
    } else if (rawPrice is String) {
      price = num.tryParse(rawPrice.replaceAll(',', '').trim());
    }
    final sortRaw = m['sortOrder'] ?? m['Index'];
    final sortOrder = sortRaw is int
        ? sortRaw
        : sortRaw is num
            ? sortRaw.toInt()
            : int.tryParse('$sortRaw') ?? 0;
    return StoreOfferItem(
      id: d.id,
      title: (m['title'] ?? m['name'] ?? '').toString().trim(),
      description: (m['description'] ?? '').toString().trim(),
      imageUrl: _resolveImageFromMap(m),
      price: price,
      isVisible: m['isVisible'] != false,
      sortOrder: sortOrder,
    );
  }

  Future<List<SpareCategoryItem>> fetchCategories() async {
    try {
      final snap = await _db.collection(_categoriesCollection).get();
      final fromDb = snap.docs
          .map((d) {
            final resolved = _resolveImageFromMap(d.data());
            return SpareCategoryItem(
              id: d.id,
              name: (d.data()['name'] ?? d.data()['title'] ?? '')
                  .toString()
                  .trim(),
              imageUrl: resolved.isEmpty ? null : resolved,
            );
          })
          .where((e) => e.name.isNotEmpty)
          .toList();

      return _sortCategoriesLikeDalilak(fromDb);
    } catch (_) {
      return const [];
    }
  }

  /// فئات لها منتجات فعلاً في المتجر.
  /// المصدر الأساسي: كتالوج الداش (`store_categories`) حتى تبقى صور الفئات كما رُفعت.
  Future<List<SpareCategoryItem>> fetchCategoriesWithProducts() async {
    final pool = await _loadProductFilterPool();
    if (pool.isEmpty) return const [];

    final catalog = await fetchCategories();
    if (catalog.isEmpty) {
      // لا يوجد كتالوج داش — اعرض أسماء الفئات من المنتجات بدون صور.
      final names = _distinctCategoryNamesFromProducts(pool);
      return _sortCategoriesLikeDalilak(
        names
            .map((n) => SpareCategoryItem(id: n, name: n, imageUrl: null))
            .toList(),
      );
    }

    final productKeys = _distinctCategoryNamesFromProducts(pool)
        .map(normSpareFieldKey)
        .where((k) => k.isNotEmpty)
        .toSet();

    final matched = <SpareCategoryItem>[];
    final matchedKeys = <String>{};

    for (final cat in catalog) {
      final key = normSpareFieldKey(cat.name);
      if (key.isEmpty || matchedKeys.contains(key)) continue;

      final hasProducts = productKeys.contains(key) ||
          pool.any((p) => spareCategoryFieldMatches(cat.name, p.category));
      if (!hasProducts) continue;

      matchedKeys.add(key);
      final img = (cat.imageUrl ?? '').trim();
      matched.add(SpareCategoryItem(
        id: cat.id,
        name: cat.name,
        imageUrl: img.isEmpty ? null : img,
      ));
    }

    // فئات موجودة في المنتجات وغير موجودة في الداش (بدون صورة).
    for (final name in _distinctCategoryNamesFromProducts(pool)) {
      final key = normSpareFieldKey(name);
      if (key.isEmpty || matchedKeys.contains(key)) continue;
      if (_findCatalogCategory(catalog, name) != null) continue;
      matchedKeys.add(key);
      matched.add(SpareCategoryItem(id: name, name: name, imageUrl: null));
    }

    return _sortCategoriesLikeDalilak(matched);
  }

  SpareCategoryItem? _findCatalogCategory(
    List<SpareCategoryItem> catalog,
    String name,
  ) {
    final key = normSpareFieldKey(name);
    if (key.isEmpty) return null;
    for (final c in catalog) {
      if (normSpareFieldKey(c.name) == key) return c;
    }
    for (final c in catalog) {
      if (spareCategoryFieldMatches(c.name, name) ||
          spareCategoryFieldMatches(name, c.name)) {
        return c;
      }
    }
    return null;
  }

  /// شركات سيارات لها منتجات (اختياري: ضمن فئة محددة).
  Future<List<SpareCarTypeItem>> fetchCarTypesWithProducts({
    String? category,
  }) async {
    final pool = await _loadProductFilterPool();
    final scoped = _productsMatchingSelections(pool, category: category);
    final names = _distinctSlashFieldNames(
      scoped,
      (p) => p.carType,
    );
    if (names.isEmpty) return const [];

    final catalog = await fetchCarTypes();
    final catalogByKey = {
      for (final c in catalog) normSpareFieldKey(c.name): c,
    };
    return names
        .map((name) {
          final cat = catalogByKey[normSpareFieldKey(name)];
          return SpareCarTypeItem(
            id: cat?.id ?? name,
            name: name,
            logoUrl: cat?.logoUrl,
          );
        })
        .toList();
  }

  /// موديلات وسنوات من المنتجات (اختياري: فئة + شركة).
  Future<List<SpareCarModelYearItem>> fetchCarModelYearsWithProducts({
    String? category,
    required String? carTypeName,
  }) async {
    if (carTypeName == null || carTypeName.trim().isEmpty) return const [];

    final pool = await _loadProductFilterPool();
    final scoped = _productsMatchingSelections(
      pool,
      category: category,
      carType: carTypeName,
    );
    if (scoped.isEmpty) return const [];

    final catalog = await fetchCarModelYears(carTypeName: carTypeName);
    final catalogImageByModel = <String, String>{};
    final catalogImageByModelYear = <String, String>{};
    for (final row in catalog) {
      final modelKey = normSpareFieldKey(row.modelName);
      final yearKey = normSpareYear(row.yearLabel);
      final img = row.imageUrl?.trim() ?? '';
      if (img.isNotEmpty) {
        catalogImageByModel.putIfAbsent(modelKey, () => img);
        catalogImageByModelYear.putIfAbsent('$modelKey|$yearKey', () => img);
      }
    }

    final out = <SpareCarModelYearItem>[];
    final seen = <String>{};
    for (final p in scoped) {
      final models = _expandSlashValues(p.carModelName);
      final years = _expandYearValues(p.carYear);
      for (final model in models) {
        for (final year in years) {
          final modelKey = normSpareFieldKey(model);
          final yearNorm = normSpareYear(year);
          final dedupe = '$modelKey|$yearNorm';
          if (!seen.add(dedupe)) continue;
          final img = catalogImageByModelYear[dedupe] ??
              catalogImageByModel[modelKey];
          out.add(
            SpareCarModelYearItem(
              id: dedupe,
              carTypeId: '',
              carTypeName: carTypeName.trim(),
              modelName: model,
              yearLabel: yearNorm,
              imageUrl: img,
            ),
          );
        }
      }
    }

    out.sort((a, b) {
      final modelCmp = a.modelName.compareTo(b.modelName);
      if (modelCmp != 0) return modelCmp;
      final ay = int.tryParse(a.yearLabel) ?? 0;
      final by = int.tryParse(b.yearLabel) ?? 0;
      if (ay != by) return ay.compareTo(by);
      return a.yearLabel.compareTo(b.yearLabel);
    });
    return out;
  }

  /// خيارات الفلتر المتقدم من المنتجات فقط (متسلسلة حسب الاختيار).
  Future<SpareProductFilterOptions> fetchFilterOptionsFromProducts({
    String? category,
    String? carType,
    String? carModel,
  }) async {
    final pool = await _loadProductFilterPool();
    final categories = _distinctCategoryNamesFromProducts(pool);
    final forCarTypes = _productsMatchingSelections(pool, category: category);
    final carTypes = _distinctSlashFieldNames(forCarTypes, (p) => p.carType);
    final forModels = _productsMatchingSelections(
      pool,
      category: category,
      carType: carType,
    );
    final carModels =
        _distinctSlashFieldNames(forModels, (p) => p.carModelName);
    final forYears = _productsMatchingSelections(
      pool,
      category: category,
      carType: carType,
      carModel: carModel,
    );
    final years = _distinctYearNamesFromProducts(forYears);

    return SpareProductFilterOptions(
      categories: categories,
      carTypes: carTypes,
      carModels: carModels,
      years: years,
    );
  }

  /// فئات فرعية مرتبطة بفئة المتجر (`parentId` أو `parentCategoryName` في المستند).
  Future<List<SpareSubCategoryItem>> fetchSubCategories({
    required String parentCategoryId,
    required String parentCategoryName,
  }) async {
    try {
      final byId = await _db
          .collection(_subCategoriesCollection)
          .where('parentId', isEqualTo: parentCategoryId)
          .limit(40)
          .get();
      if (byId.docs.isNotEmpty) {
        return _mapSubCategoryDocs(byId.docs);
      }
      final byName = await _db
          .collection(_subCategoriesCollection)
          .where('parentCategoryName', isEqualTo: parentCategoryName)
          .limit(40)
          .get();
      return _mapSubCategoryDocs(byName.docs);
    } catch (_) {
      return const [];
    }
  }

  List<SpareSubCategoryItem> _mapSubCategoryDocs(
      List<QueryDocumentSnapshot<Map<String, dynamic>>> docs) {
    return docs
        .map((d) {
          final m = d.data();
          final name =
              (m['name'] ?? m['title'] ?? '').toString().trim();
          if (name.isEmpty) return null;
          return SpareSubCategoryItem(
            id: d.id,
            name: name,
            imageUrl: _resolveImageFromMap(m),
          );
        })
        .whereType<SpareSubCategoryItem>()
        .toList();
  }

  Future<List<SpareCarTypeItem>> fetchCarTypes() async {
    try {
      final snap = await _db.collection(_carTypesCollection).get();
      final fromDb = snap.docs
          .map((d) => SpareCarTypeItem(
                id: d.id,
                name: (d.data()['name'] ?? '').toString().trim(),
                logoUrl: _resolveImageFromMap(d.data()),
              ))
          .where((e) => e.name.isNotEmpty)
          .toList();

      return fromDb;
    } catch (_) {
      return const [];
    }
  }

  /// علامات السيارات للورش وسؤال الزبون (مجموعة `car_marks` من الداش).
  Future<List<SpareCarTypeItem>> fetchCarMarks() async {
    try {
      QuerySnapshot<Map<String, dynamic>> snap;
      try {
        snap = await _db.collection(_carMarksCollection).orderBy('sortOrder').get();
      } catch (_) {
        snap = await _db.collection(_carMarksCollection).get();
      }
      final fromDb = snap.docs
          .map((d) {
            final m = d.data();
            final name = (m['nameAr'] ?? m['name'] ?? '').toString().trim();
            return SpareCarTypeItem(
              id: d.id,
              name: name,
              logoUrl: _resolveImageFromMap(m),
            );
          })
          .where((e) => e.name.isNotEmpty)
          .toList();
      return fromDb;
    } catch (_) {
      return const [];
    }
  }

  Future<List<SpareCarModelYearItem>> fetchCarModelYears({
    required String? carTypeName,
  }) async {
    if (carTypeName == null || carTypeName.trim().isEmpty) return const [];
    try {
      final want = _normKey(carTypeName);
      var snap = await _db
          .collection(_carModelsCollection)
          .where('carTypeName', isEqualTo: carTypeName.trim())
          .get();
      if (snap.docs.isEmpty) {
        snap = await _db.collection(_carModelsCollection).limit(400).get();
      }
      return snap.docs
          .map((d) {
            final m = d.data();
            final typeName = (m['carTypeName'] ?? '').toString().trim();
            if (_normKey(typeName) != want) return null;
            final modelName = (m['modelName'] ?? '').toString().trim();
            final year = _normYear((m['year'] ?? '').toString());
            if (modelName.isEmpty || year.isEmpty) return null;
            return SpareCarModelYearItem(
              id: d.id,
              carTypeId: (m['carTypeId'] ?? '').toString(),
              carTypeName: typeName,
              modelName: modelName,
              yearLabel: year,
              imageUrl: _resolveImageFromMap(m),
            );
          })
          .whereType<SpareCarModelYearItem>()
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<List<SpareBrandItem>> fetchBrands() async {
    try {
      final snap = await _db.collection(_brandsCollection).limit(50).get();
      final fromDb = snap.docs
          .map((d) => SpareBrandItem(
                id: d.id,
                name: (d.data()['name'] ?? d.data()['brandName'] ?? '')
                    .toString()
                    .trim(),
                // صورة البراند في الداش تُحفظ غالباً في logoUrl.
                logoUrl: _resolveBrandLogo(d.data()),
              ))
          .where((e) => e.name.isNotEmpty)
          .toList();
      return fromDb;
    } catch (_) {}

    return const [];
  }

  static String _normBrandKey(String value) =>
      value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  bool _isBrowseScoped({
    String? category,
    String? subCategory,
    String? carType,
    String? carModelName,
    String? carYear,
  }) {
    bool has(String? v) => v != null && v.trim().isNotEmpty;
    return has(category) ||
        has(subCategory) ||
        has(carType) ||
        has(carModelName) ||
        has(carYear);
  }

  int _resultLimitForScope({
    required bool scoped,
    required int homeLimit,
  }) =>
      scoped ? _scopedResultsLimit : homeLimit;

  /// يجلب كل مستندات المنتجات بالصفحات (يدعم آلاف المنتجات).
  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>>
      _fetchAllProductDocs({
    void Function(List<QueryDocumentSnapshot<Map<String, dynamic>>> soFar)?
        onPage,
  }) async {
    final all = <QueryDocumentSnapshot<Map<String, dynamic>>>[];
    QueryDocumentSnapshot<Map<String, dynamic>>? last;
    while (true) {
      Query<Map<String, dynamic>> q = _db
          .collection(_productsCollection)
          .orderBy(FieldPath.documentId)
          .limit(_productsPageSize);
      if (last != null) {
        q = q.startAfterDocument(last);
      }
      final snap = await q.get();
      if (snap.docs.isEmpty) break;
      all.addAll(snap.docs);
      last = snap.docs.last;
      onPage?.call(List<QueryDocumentSnapshot<Map<String, dynamic>>>.unmodifiable(
        all,
      ));
      if (snap.docs.length < _productsPageSize) break;
    }
    return all;
  }

  Future<List<StoreProductItem>> fetchProductsByBrand(
    String brandName, {
    int limit = 10000,
    void Function(List<StoreProductItem> soFar)? onProgress,
  }) async {
    final key = _normBrandKey(brandName);
    if (key.isEmpty) return const [];

    List<StoreProductItem> mapBrand(List<StoreProductItem> pool) {
      final items =
          pool.where((p) => _normBrandKey(p.brandName) == key).toList();
      items.sort((a, b) {
        final ca = a.createdAt;
        final cb = b.createdAt;
        if (ca != null && cb != null) return cb.compareTo(ca);
        return 0;
      });
      if (items.length <= limit) return items;
      return items.take(limit).toList();
    }

    final items = await _loadProductFilterPool(
      onProgress: onProgress == null
          ? null
          : (pool) => onProgress(mapBrand(pool)),
    );
    return mapBrand(items);
  }

  Future<List<StoreProductItem>> fetchFeaturedProducts({
    required String searchText,
    required String? category,
    String? subCategory,
    required String? carType,
    required String? carModelName,
    required String? carYear,
    void Function(List<StoreProductItem> soFar)? onProgress,
  }) async {
    final scoped = _isBrowseScoped(
      category: category,
      subCategory: subCategory,
      carType: carType,
      carModelName: carModelName,
      carYear: carYear,
    );
    List<StoreProductItem> map(List<StoreProductItem> pool) {
      final featured = pool.where((p) => p.isFeatured).toList();
      return _applyFiltersAndLimit(
        featured,
        searchText,
        category,
        subCategory,
        carType,
        carModelName,
        carYear,
        limit: _resultLimitForScope(scoped: scoped, homeLimit: 50),
      );
    }

    final pool = await _loadProductFilterPool(
      onProgress:
          onProgress == null ? null : (soFar) => onProgress(map(soFar)),
    );
    return map(pool);
  }

  Future<List<StoreProductItem>> fetchNewArrivals({
    required String searchText,
    required String? category,
    String? subCategory,
    required String? carType,
    required String? carModelName,
    required String? carYear,
    void Function(List<StoreProductItem> soFar)? onProgress,
  }) async {
    final scoped = _isBrowseScoped(
      category: category,
      subCategory: subCategory,
      carType: carType,
      carModelName: carModelName,
      carYear: carYear,
    );
    List<StoreProductItem> map(List<StoreProductItem> pool) {
      final sorted = List<StoreProductItem>.from(pool);
      sorted.sort((a, b) {
        final ca = a.createdAt;
        final cb = b.createdAt;
        if (ca != null && cb != null) return cb.compareTo(ca);
        if (ca != null) return -1;
        if (cb != null) return 1;
        return 0;
      });
      return _applyFiltersAndLimit(
        sorted,
        searchText,
        category,
        subCategory,
        carType,
        carModelName,
        carYear,
        limit: _resultLimitForScope(scoped: scoped, homeLimit: 50),
      );
    }

    final pool = await _loadProductFilterPool(
      onProgress:
          onProgress == null ? null : (soFar) => onProgress(map(soFar)),
    );
    return map(pool);
  }

  Future<List<StoreProductItem>> fetchRandomPicks({
    required String searchText,
    required String? category,
    String? subCategory,
    required String? carType,
    required String? carModelName,
    required String? carYear,
    void Function(List<StoreProductItem> soFar)? onProgress,
  }) async {
    final scoped = _isBrowseScoped(
      category: category,
      subCategory: subCategory,
      carType: carType,
      carModelName: carModelName,
      carYear: carYear,
    );
    List<StoreProductItem> map(List<StoreProductItem> pool, {required bool shuffle}) {
      final all = _applyFiltersAndLimit(
        pool,
        searchText,
        category,
        subCategory,
        carType,
        carModelName,
        carYear,
        limit: _resultLimitForScope(scoped: scoped, homeLimit: 120),
      );
      if (shuffle) all.shuffle(Random());
      if (scoped) return all;
      return all.take(50).toList();
    }

    final pool = await _loadProductFilterPool(
      onProgress: onProgress == null
          ? null
          : (soFar) => onProgress(map(soFar, shuffle: false)),
    );
    return map(pool, shuffle: true);
  }

  Future<List<StoreProductItem>> fetchDiscountSliderProducts({
    required String searchText,
    required String? category,
    required String? carType,
    required String? carModelName,
    required String? carYear,
  }) async {
    List<StoreProductItem> source;
    try {
      final snap = await _db
          .collection(_productsCollection)
          .where('showInDiscountSlider', isEqualTo: true)
          .get();
      source = _mapProducts(snap.docs);
    } catch (_) {
      source = (await _loadProductFilterPool())
          .where(
            (p) =>
                p.oldPrice != null &&
                p.price != null &&
                p.oldPrice != p.price,
          )
          .toList();
    }
    final scoped = _isBrowseScoped(
      category: category,
      carType: carType,
      carModelName: carModelName,
      carYear: carYear,
    );
    return _applyFiltersAndLimit(
      source,
      searchText,
      category,
      null,
      carType,
      carModelName,
      carYear,
      limit: _resultLimitForScope(scoped: scoped, homeLimit: 30),
    );
  }

  /// مجموعة المنتجات للبحث والفلتر (كل المنتجات من Firestore بالصفحات).
  Future<List<StoreProductItem>> _loadProductFilterPool({
    void Function(List<StoreProductItem> soFar)? onProgress,
  }) async {
    final cachedAt = _productNamePoolCachedAt;
    final cache = _productNamePoolCache;
    if (cache != null &&
        cachedAt != null &&
        DateTime.now().difference(cachedAt) < _productNamePoolTtl) {
      onProgress?.call(cache);
      return cache;
    }
    final docs = await _fetchAllProductDocs(
      onPage: onProgress == null
          ? null
          : (soFar) => onProgress(_mapProducts(soFar)),
    );
    final items = _mapProducts(docs);
    _productNamePoolCache = items;
    _productNamePoolCachedAt = DateTime.now();
    onProgress?.call(items);
    return items;
  }

  /// نتائج مفلترة كاملة (لشاشة المزيد / التصفح) مع بث تدريجي أثناء الجلب.
  Future<List<StoreProductItem>> fetchScopedProducts({
    required String searchText,
    required String? category,
    String? subCategory,
    required String? carType,
    required String? carModelName,
    required String? carYear,
    void Function(List<StoreProductItem> soFar)? onProgress,
  }) async {
    List<StoreProductItem> filterPool(List<StoreProductItem> pool) {
      final sorted = List<StoreProductItem>.from(pool);
      sorted.sort((a, b) {
        final ca = a.createdAt;
        final cb = b.createdAt;
        if (ca != null && cb != null) return cb.compareTo(ca);
        if (ca != null) return -1;
        if (cb != null) return 1;
        return 0;
      });
      return _applyFiltersAndLimit(
        sorted,
        searchText,
        category,
        subCategory,
        carType,
        carModelName,
        carYear,
        limit: _scopedResultsLimit,
      );
    }

    final pool = await _loadProductFilterPool(
      onProgress: onProgress == null
          ? null
          : (soFar) => onProgress(filterPool(soFar)),
    );
    return filterPool(pool);
  }

  Future<List<StoreProductItem>> _loadProductNamePool() =>
      _loadProductFilterPool();

  /// مقترحات أسماء المنتجات أثناء الكتابة (بيانات حقيقية من Firestore).
  Future<List<ProductNameSuggestion>> fetchProductNameSuggestions(
    String query, {
    int limit = 8,
  }) async {
    final q = query.trim().toLowerCase();
    if (q.length < 2) return const [];

    final products = await fetchProductsByNameSearch(query, limit: 40);
    final seen = <String>{};
    final out = <ProductNameSuggestion>[];
    for (final p in products) {
      final key = p.productName.trim().toLowerCase();
      if (key.isEmpty || !seen.add(key)) continue;
      out.add(ProductNameSuggestion(
        productId: p.id,
        productName: p.productName,
        imageUrl: p.imageUrl.isNotEmpty ? p.imageUrl : null,
      ));
      if (out.length >= limit) break;
    }
    return out;
  }

  /// نتائج البحث حسب اسم المنتج فقط.
  Future<List<StoreProductItem>> fetchProductsByNameSearch(
    String searchText, {
    int limit = 80,
  }) async {
    final q = searchText.trim().toLowerCase();
    if (q.isEmpty) return const [];

    final pool = await _loadProductNamePool();
    final matched =
        pool.where((p) => _matchesProductName(p, q)).toList(growable: false);
    matched.sort((a, b) {
      final aName = a.productName.toLowerCase();
      final bName = b.productName.toLowerCase();
      final aStarts = aName.startsWith(q);
      final bStarts = bName.startsWith(q);
      if (aStarts != bStarts) return aStarts ? -1 : 1;
      return aName.compareTo(bName);
    });
    if (matched.length <= limit) return matched;
    return matched.take(limit).toList();
  }

  Future<List<StoreProductItem>> fetchAdvancedFilterPool({
    required String searchText,
    required String? category,
  }) async {
    return _applyFiltersAndLimit(
      await _loadProductFilterPool(),
      searchText,
      category,
      null,
      null,
      null,
      null,
      limit: _scopedResultsLimit,
    );
  }

  Future<List<StoreProductItem>> fetchRelatedByCategory({
    required String category,
    String? subCategory,
    required String excludeProductId,
    int limit = 20,
  }) async {
    if (category.isEmpty) return [];
    final mapped = (await _loadProductFilterPool())
        .where((p) => p.id != excludeProductId)
        .toList();
    return _applyFiltersAndLimit(
      mapped,
      '',
      category,
      subCategory,
      null,
      null,
      null,
      limit: limit,
    );
  }

  Future<List<StoreProductItem>> fetchRelatedBySpec({
    required String category,
    required String carType,
    required String carModelName,
    required String carYear,
    required String excludeProductId,
    int limit = 20,
  }) async {
    if (category.isEmpty) return [];
    final mapped = (await _loadProductFilterPool()).where((p) {
      if (p.id == excludeProductId) return false;
      if (!spareCategoryFieldMatches(category, p.category)) return false;
      if (!_fieldMatches(carType, p.carType)) return false;
      if (!_fieldMatches(carModelName, p.carModelName)) return false;
      if (!_fieldMatchesYear(carYear, p.carYear)) return false;
      return true;
    }).toList();
    if (mapped.length <= limit) return mapped;
    return mapped.take(limit).toList();
  }

  List<StoreProductItem> _mapProducts(List<QueryDocumentSnapshot<Map<String, dynamic>>> docs) {
    return docs.map((d) {
      final m = d.data();
      final createdAtRaw = m['createdAt'];
      DateTime? createdAt;
      if (createdAtRaw is Timestamp) {
        createdAt = createdAtRaw.toDate();
      } else if (createdAtRaw is String && createdAtRaw.isNotEmpty) {
        createdAt = DateTime.tryParse(createdAtRaw);
      }
      final legacyModelYear = (m['carModelYear'] ?? m['modelYear'] ?? '')
          .toString()
          .trim();
      String parsedModelName = '';
      String parsedYear = '';
      if (legacyModelYear.contains('-')) {
        final parts = legacyModelYear.split('-');
        if (parts.isNotEmpty) parsedModelName = parts.first.trim();
        if (parts.length > 1) parsedYear = parts.sublist(1).join('-').trim();
      }

      final rawName = (m['productName'] ?? '').toString().trim();
      final rawMaterial = (m['materialNumber'] ?? m['sku'] ?? m['partNumber'] ?? '')
          .toString()
          .trim();

      return StoreProductItem(
        id: d.id,
        productName: rawName.isNotEmpty ? rawName : rawMaterial,
        materialNumber: rawMaterial,
        category: (m['category'] ?? '').toString().trim(),
        subCategory: (m['subCategory'] ?? m['subcategory'] ?? '').toString().trim(),
        carType: (m['carType'] ?? '').toString().trim(),
        isFeatured: m['isFeatured'] == true,
        createdAt: createdAt,
        imageUrl: _resolveImageFromMap(m),
        imageUrls: _resolveProductImages(m),
        brandName: (m['brandName'] ?? '').toString().trim(),
        brandLogoUrl: _resolveBrandLogo(m),
        price: m['price'] is num ? m['price'] as num : null,
        oldPrice: _parseOptionalNum(m['oldPrice']),
        description: (m['description'] ?? m['productDescription'] ?? '')
            .toString()
            .trim(),
        availableQuantity: _asInt(m['quantity'] ?? m['availableQuantity']),
        carModelName: (m['carModelName'] ?? m['modelName'] ?? parsedModelName)
            .toString()
            .trim(),
        carYear: (m['carYear'] ?? m['year'] ?? parsedYear).toString().trim(),
        origin: (m['origin'] ?? '').toString().trim(),
        warranty: (m['warranty'] ?? '').toString().trim(),
      );
    }).where((p) => p.productName.trim().isNotEmpty).toList();
  }

  int _asInt(dynamic raw) {
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    if (raw is String) return int.tryParse(raw) ?? 0;
    return 0;
  }

  num? _parseOptionalNum(dynamic raw) {
    if (raw == null) return null;
    if (raw is num) return raw;
    if (raw is String) {
      final t = raw.replaceAll(',', '').trim();
      if (t.isEmpty) return null;
      return num.tryParse(t);
    }
    return null;
  }

  List<String> _resolveProductImages(Map<String, dynamic> m) {
    final List<String> out = [];
    void pushIfValid(dynamic raw) {
      final resolved = _resolveImage(raw);
      if (resolved.isNotEmpty && !out.contains(resolved)) {
        out.add(resolved);
      }
    }

    final listRaw = m['imageUrls'] ?? m['images'] ?? m['productImages'];
    if (listRaw is List) {
      for (final item in listRaw) {
        pushIfValid(item);
        if (out.length >= 3) break;
      }
    }

    if (out.isEmpty) {
      pushIfValid(m['imageUrl']);
      pushIfValid(m['image']);
      pushIfValid(m['MediaPath']);
      pushIfValid(m['coverImage']);
    }
    if (out.isEmpty) return const [];
    if (out.length > 3) return out.take(3).toList();
    return out;
  }

  List<StoreProductItem> _applyFiltersAndLimit(
    List<StoreProductItem> input,
    String searchText,
    String? category,
    String? subCategory,
    String? carType,
    String? carModelName,
    String? carYear, {
    int limit = 50,
  }) {
    final q = searchText.trim().toLowerCase();
    final filtered = input.where((p) {
      if (q.isNotEmpty && !_matchesSearch(p, q)) return false;
      if (!spareCategoryFieldMatches(category, p.category)) return false;
      if (subCategory != null && subCategory.trim().isNotEmpty) {
        final productSub = p.subCategory.trim();
        if (productSub.isNotEmpty &&
            !_fieldMatches(subCategory, productSub)) {
          return false;
        }
      }
      if (!_fieldMatches(carType, p.carType)) return false;
      if (!_fieldMatches(carModelName, p.carModelName)) return false;
      if (!_fieldMatchesYear(carYear, p.carYear)) return false;
      return true;
    }).toList();
    if (filtered.length <= limit) return filtered;
    return filtered.take(limit).toList();
  }

  String _resolveBrandLogo(Map<String, dynamic> m) {
    final raw = m['brandLogoUrl'] ?? m['brandLogo'] ?? m['logoUrl'];
    if (raw == null) return '';
    return _resolveImage(raw);
  }

  String _resolveImageFromMap(Map<String, dynamic> m) {
    // imageUrl أولاً (فئات الداش)، ثم logoUrl (براندات/أنواع)، مع تجاهل القيم الفارغة.
    const keys = <String>[
      'imageUrl',
      'logoUrl',
      'bannerUrl',
      'coverImage',
      'url',
      'image',
      'MediaPath',
    ];
    for (final key in keys) {
      final raw = m[key];
      if (raw == null) continue;
      if (raw is String && raw.trim().isEmpty) continue;
      final resolved = _resolveImage(raw);
      if (resolved.isNotEmpty) return resolved;
    }
    return '';
  }

  String _resolveImage(dynamic raw) {
    if (raw is String) {
      final s = raw.trim();
      if (s.isEmpty) return '';
      return firebaseUploadPublicUrl(s);
    }
    if (raw is Map) {
      final map = Map<String, dynamic>.from(raw);
      final fileName = (map['filename'] ?? '').toString().trim();
      if (fileName.isNotEmpty) return firebaseUploadPublicUrl(fileName);
      final url = (map['url'] ?? map['imageUrl'] ?? '').toString().trim();
      if (url.isNotEmpty) return firebaseUploadPublicUrl(url);
    }
    return '';
  }

  /// ترتيب عرض الفئات عند وجودها في الداش.
  int _categoryDalilakOrderKey(String name) {
    final n = name.trim();
    if (n.contains('منوع')) return 0;
    if (n.contains('محرك')) return 1;
    if (n.contains('كهرب')) return 2;
    if (n.contains('صدر') || n.contains('بريك')) return 3;
    if (n.contains('غيار')) return 4;
    if (n.contains('تخفيض')) return 5;
    return 100;
  }

  List<SpareCategoryItem> _sortCategoriesLikeDalilak(List<SpareCategoryItem> items) {
    final copy = List<SpareCategoryItem>.from(items);
    copy.sort((a, b) {
      final cmp = _categoryDalilakOrderKey(a.name).compareTo(_categoryDalilakOrderKey(b.name));
      if (cmp != 0) return cmp;
      return a.name.compareTo(b.name);
    });
    return copy;
  }

  String _normKey(String value) =>
      value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  List<StoreProductItem> _productsMatchingSelections(
    List<StoreProductItem> pool, {
    String? category,
    String? carType,
    String? carModel,
  }) {
    return pool.where((p) {
      if (!spareCategoryFieldMatches(category, p.category)) return false;
      if (!spareMultiFieldMatches(carType, p.carType)) return false;
      if (!spareMultiFieldMatches(carModel, p.carModelName)) return false;
      return true;
    }).toList();
  }

  List<String> _expandSlashValues(String raw) {
    final parts = splitSlashFieldValues(raw);
    if (parts.isNotEmpty) return parts;
    final single = raw.trim();
    return single.isEmpty ? const [] : [single];
  }

  List<String> _expandYearValues(String raw) {
    final parts = splitYearFieldValues(raw);
    if (parts.isNotEmpty) return parts;
    final single = normSpareYear(raw);
    return single.isEmpty ? const [] : [single];
  }

  List<String> _sortedDistinctValues(Map<String, String> byKey) {
    final values = byKey.values.toList();
    values.sort((a, b) => a.compareTo(b));
    return values;
  }

  List<String> _distinctCategoryNamesFromProducts(
    List<StoreProductItem> products,
  ) {
    final byKey = <String, String>{};
    for (final p in products) {
      for (final part in _expandPlusValues(p.category)) {
        final key = normSpareFieldKey(part);
        if (key.isEmpty) continue;
        byKey.putIfAbsent(key, () => part);
      }
    }
    return _sortedDistinctValues(byKey);
  }

  List<String> _expandPlusValues(String raw) {
    final parts = splitPlusFieldValues(raw);
    if (parts.isNotEmpty) return parts;
    final single = raw.trim();
    return single.isEmpty ? const [] : [single];
  }

  List<String> _distinctSlashFieldNames(
    List<StoreProductItem> products,
    String Function(StoreProductItem) read,
  ) {
    final byKey = <String, String>{};
    for (final p in products) {
      for (final part in _expandSlashValues(read(p))) {
        final key = normSpareFieldKey(part);
        if (key.isEmpty) continue;
        byKey.putIfAbsent(key, () => part);
      }
    }
    return _sortedDistinctValues(byKey);
  }

  List<String> _distinctYearNamesFromProducts(List<StoreProductItem> products) {
    final byKey = <String, String>{};
    for (final p in products) {
      for (final part in _expandYearValues(p.carYear)) {
        final key = normSpareYear(part);
        if (key.isEmpty) continue;
        byKey.putIfAbsent(key, () => part);
      }
    }
    final values = byKey.values.toList();
    values.sort((a, b) {
      final ay = int.tryParse(a) ?? 0;
      final by = int.tryParse(b) ?? 0;
      if (ay != by) return ay.compareTo(by);
      return a.compareTo(b);
    });
    return values;
  }

  String _normYear(String value) {
    var y = value.trim();
    if (y.endsWith('.0')) {
      y = y.substring(0, y.length - 2);
    }
    return y;
  }

  bool _fieldMatches(String? filter, String value) =>
      spareMultiFieldMatches(filter, value);

  bool _fieldMatchesYear(String? filter, String value) =>
      spareMultiYearMatches(filter, value);

  bool _matchesProductName(StoreProductItem p, String q) {
    final name = p.productName.trim().toLowerCase();
    if (name.isEmpty) return false;
    final words = q.split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    for (final word in words) {
      if (!name.contains(word)) return false;
    }
    return true;
  }

  bool _matchesSearch(StoreProductItem p, String q) =>
      _matchesProductName(p, q);
}
