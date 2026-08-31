class SpareCategoryItem {
  final String id;
  final String name;
  final String? imageUrl;

  const SpareCategoryItem({
    required this.id,
    required this.name,
    this.imageUrl,
  });
}

/// فئة فرعية تحت فئة المتجر؛ تُحمَّل من مجموعة `store_subcategories` في Firestore.
class SpareSubCategoryItem {
  final String id;
  final String name;
  final String? imageUrl;

  const SpareSubCategoryItem({
    required this.id,
    required this.name,
    this.imageUrl,
  });
}

class SpareCarTypeItem {
  final String id;
  final String name;
  final String? logoUrl;

  const SpareCarTypeItem({
    required this.id,
    required this.name,
    this.logoUrl,
  });
}

class SpareCarModelYearItem {
  final String id;
  final String carTypeId;
  final String carTypeName;
  final String modelName;
  final String yearLabel;
  /// صورة من الداش (مثلاً `imageUrl` / `coverImage` في مستند `store_car_models`).
  final String? imageUrl;

  const SpareCarModelYearItem({
    required this.id,
    required this.carTypeId,
    required this.carTypeName,
    required this.modelName,
    required this.yearLabel,
    this.imageUrl,
  });

  String get displayName => '$modelName - $yearLabel';
}

/// خيارات الفلتر المستخرجة من المنتجات الحقيقية في `store_products`.
class SpareProductFilterOptions {
  final List<String> categories;
  final List<String> carTypes;
  final List<String> carModels;
  final List<String> years;

  const SpareProductFilterOptions({
    this.categories = const [],
    this.carTypes = const [],
    this.carModels = const [],
    this.years = const [],
  });
}

class SpareBrandItem {
  final String id;
  final String name;
  final String? logoUrl;

  const SpareBrandItem({
    required this.id,
    required this.name,
    this.logoUrl,
  });
}

class StoreBannerItem {
  final String id;
  final String imageUrl;

  const StoreBannerItem({
    required this.id,
    required this.imageUrl,
  });
}

/// مقترح بحث من اسم منتج حقيقي في `store_products`.
class ProductNameSuggestion {
  final String productId;
  final String productName;
  final String? imageUrl;

  const ProductNameSuggestion({
    required this.productId,
    required this.productName,
    this.imageUrl,
  });
}

/// باكج عرض متكامل يُشترى دفعة واحدة من سلايد العروض.
class StoreOfferItem {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final num? price;
  final bool isVisible;
  final int sortOrder;

  const StoreOfferItem({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.price,
    this.isVisible = true,
    this.sortOrder = 0,
  });

  String get displayTitle {
    final t = title.trim();
    if (t.isNotEmpty) return t;
    return 'عرض';
  }
}

class StoreProductItem {
  final String id;
  final String productName;
  final String materialNumber;
  final String category;
  /// فئة فرعية اختيارية من المنتج (حقل `subCategory` في Firestore).
  final String subCategory;
  final String carType;
  final bool isFeatured;
  final DateTime? createdAt;
  final String imageUrl;
  final List<String> imageUrls;
  final String brandName;
  final String? brandLogoUrl;
  final num? price;
  final num? oldPrice;
  final String description;
  final int availableQuantity;
  final String carModelName;
  final String carYear;
  final String origin;
  final String warranty;

  const StoreProductItem({
    required this.id,
    required this.productName,
    this.materialNumber = '',
    required this.category,
    this.subCategory = '',
    required this.carType,
    required this.isFeatured,
    required this.createdAt,
    required this.imageUrl,
    required this.imageUrls,
    required this.brandName,
    required this.brandLogoUrl,
    required this.price,
    this.oldPrice,
    required this.description,
    required this.availableQuantity,
    required this.carModelName,
    required this.carYear,
    this.origin = '',
    this.warranty = '',
  });
}
