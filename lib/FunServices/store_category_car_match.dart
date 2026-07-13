/// مطابقة أسئل «اسأل جحا» مع تخصص الورشة (فئة + نوع سيارة).
class StoreCategoryCarMatch {
  static List<String> idsFrom(dynamic raw) {
    if (raw is List) {
      return raw
          .map((e) => e.toString().trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }
    if (raw is String && raw.trim().isNotEmpty) {
      return [raw.trim()];
    }
    return const <String>[];
  }

  static bool askMatchesWorkshop(
    Map<String, dynamic> ask,
    Map<String, dynamic> workshop,
  ) {
    final askCats = idsFrom(ask['StoreCategoryIds']);
    final askCars = idsFrom(ask['StoreCarTypeIds']);
    final workshopCats = idsFrom(workshop['StoreCategoryIds']);
    final workshopCars = idsFrom(workshop['StoreCarTypeIds']);
    if (askCats.isEmpty ||
        askCars.isEmpty ||
        workshopCats.isEmpty ||
        workshopCars.isEmpty) {
      return false;
    }
    final categoryMatch =
        askCats.any((id) => workshopCats.contains(id));
    final carTypeMatch =
        askCars.any((id) => workshopCars.contains(id));
    return categoryMatch && carTypeMatch;
  }
}
