import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_product_details_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_slider_products_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_store_repository.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/product_horizontal_list.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/spare_dashboard_pick_grid.dart';

/// تسلسل: فئة المنتج (من الشاشة السابقة) → شركة السيارة → الموديل → السنة → النتائج.
/// الضغط على أي خيار ينتقل مباشرة دون زر «التالي»؛ الصور من حقول Firestore.
class SparePartsBrowseSequenceScreen extends StatefulWidget {
  final SpareCategoryItem parentCategory;

  const SparePartsBrowseSequenceScreen({
    super.key,
    required this.parentCategory,
  });

  @override
  State<SparePartsBrowseSequenceScreen> createState() =>
      _SparePartsBrowseSequenceScreenState();
}

class _SparePartsBrowseSequenceScreenState
    extends State<SparePartsBrowseSequenceScreen> {
  static const int _horizontalPreviewCount = 20;

  final SpareStoreRepository _repo = SpareStoreRepository();

  bool _loadingInit = true;
  bool _loadingModels = false;
  bool _loadingYearProducts = false;
  List<SpareCarTypeItem> _carTypes = [];
  List<SpareCarModelYearItem> _carModelYears = [];
  List<StoreProductItem> _yearFeatured = [];
  List<StoreProductItem> _yearArrivals = [];
  List<StoreProductItem> _yearRandom = [];

  String? _selectedCarType;
  String? _selectedModelName;
  String? _selectedYear;

  late List<String> _steps;
  int _stepIndex = 0;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final cars = await _repo.fetchCarTypesWithProducts(
      category: widget.parentCategory.name,
    );
    if (!mounted) return;
    setState(() {
      _carTypes = cars;
      _steps = ['car', 'model', 'year'];
      _loadingInit = false;
    });
  }

  Future<void> _reloadModelsForCarType() async {
    final list = await _repo.fetchCarModelYearsWithProducts(
      category: widget.parentCategory.name,
      carTypeName: _selectedCarType,
    );
    if (!mounted) return;
    setState(() {
      _carModelYears = list;
      _selectedModelName = null;
      _selectedYear = null;
    });
  }

  String get _currentStepKey => _steps[_stepIndex];

  String get _stepTitle {
    switch (_currentStepKey) {
      case 'sub':
        return '';
      case 'car':
        return 'شركة السيارة';
      case 'model':
        return 'موديل السيارة';
      case 'year':
        return 'سنة الصنع';
      default:
        return '';
    }
  }

  String? _normImg(String? u) {
    if (u == null) return null;
    final t = u.trim();
    return t.isEmpty ? null : t;
  }

  String _norm(String value) =>
      value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  List<SpareCarModelYearItem> get _modelsForType {
    if (_selectedCarType == null) return const [];
    final want = _norm(_selectedCarType!);
    return _carModelYears
        .where((e) => _norm(e.carTypeName) == want)
        .toList();
  }

  /// صف واحد لكل موديل؛ يُفضَّل السجل الذي فيه صورة من الداش.
  List<SpareCarModelYearItem> get _distinctModelsForGrid {
    final byName = <String, SpareCarModelYearItem>{};
    for (final e in _modelsForType) {
      final existing = byName[e.modelName];
      if (existing == null) {
        byName[e.modelName] = e;
        continue;
      }
      final exImg = existing.imageUrl?.trim() ?? '';
      final newImg = e.imageUrl?.trim() ?? '';
      if (exImg.isEmpty && newImg.isNotEmpty) {
        byName[e.modelName] = e;
      }
    }
    return byName.values.toList();
  }

  List<SpareCarModelYearItem> get _yearsForModel {
    if (_selectedCarType == null || _selectedModelName == null) {
      return const [];
    }
    return _carModelYears
        .where((e) =>
            _norm(e.carTypeName) == _norm(_selectedCarType!) &&
            _norm(e.modelName) == _norm(_selectedModelName!))
        .toList();
  }

  List<StoreProductItem> _preview(List<StoreProductItem> items) {
    if (items.length <= _horizontalPreviewCount) return items;
    return items.take(_horizontalPreviewCount).toList();
  }

  VoidCallback? _moreAction(String title, List<StoreProductItem> items) {
    if (items.length <= _horizontalPreviewCount) return null;
    return () {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => SpareSliderProductsScreen(
            title: title,
            products: items,
          ),
        ),
      );
    };
  }

  Future<void> _loadYearProducts(String year) async {
    if (_selectedCarType == null || _selectedModelName == null) return;
    setState(() {
      _loadingYearProducts = true;
      _yearFeatured = [];
      _yearArrivals = [];
      _yearRandom = [];
    });

    void onFeatured(List<StoreProductItem> soFar) {
      if (!mounted) return;
      setState(() {
        _yearFeatured = soFar;
        _loadingYearProducts = false;
      });
    }

    void onArrivals(List<StoreProductItem> soFar) {
      if (!mounted) return;
      setState(() {
        _yearArrivals = soFar;
        _loadingYearProducts = false;
      });
    }

    void onRandom(List<StoreProductItem> soFar) {
      if (!mounted) return;
      setState(() {
        _yearRandom = soFar;
        _loadingYearProducts = false;
      });
    }

    final featured = _repo.fetchFeaturedProducts(
      searchText: '',
      category: widget.parentCategory.name,
      carType: _selectedCarType!,
      carModelName: _selectedModelName!,
      carYear: year,
      onProgress: onFeatured,
    );
    final arrivals = _repo.fetchNewArrivals(
      searchText: '',
      category: widget.parentCategory.name,
      carType: _selectedCarType!,
      carModelName: _selectedModelName!,
      carYear: year,
      onProgress: onArrivals,
    );
    final random = _repo.fetchRandomPicks(
      searchText: '',
      category: widget.parentCategory.name,
      carType: _selectedCarType!,
      carModelName: _selectedModelName!,
      carYear: year,
      onProgress: onRandom,
    );
    final res = await Future.wait<List<StoreProductItem>>([
      featured,
      arrivals,
      random,
    ]);
    if (!mounted) return;
    setState(() {
      _yearFeatured = res[0];
      _yearArrivals = res[1];
      _yearRandom = res[2];
      _loadingYearProducts = false;
    });
  }

  void _onBack() {
    if (_stepIndex == 0) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _stepIndex -= 1;
      if (_steps[_stepIndex] == 'car') {
        _selectedModelName = null;
        _selectedYear = null;
        _carModelYears = [];
        _yearFeatured = [];
        _yearArrivals = [];
        _yearRandom = [];
      }
      if (_steps[_stepIndex] == 'model') {
        _selectedYear = null;
        _yearFeatured = [];
        _yearArrivals = [];
        _yearRandom = [];
      }
    });
  }

  void _onCarPicked(SparePickItem pick) async {
    setState(() {
      _selectedCarType = pick.label;
      _loadingModels = true;
    });
    await _reloadModelsForCarType();
    if (!mounted) return;
    setState(() => _loadingModels = false);
    if (_distinctModelsForGrid.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'لا توجد موديلات لهذا النوع في القائمة.',
            textAlign: TextAlign.right,
            style: TextStyle(fontFamily: 'Cairo'),
          ),
        ),
      );
      return;
    }
    setState(() => _stepIndex++);
  }

  void _onModelPicked(SparePickItem pick) {
    setState(() => _selectedModelName = pick.label);
    setState(() => _stepIndex++);
  }

  void _onYearPicked(String year) {
    setState(() {
      _selectedYear = year;
      _yearFeatured = [];
      _yearArrivals = [];
      _yearRandom = [];
    });
    _loadYearProducts(year);
  }

  void _onTapProduct(StoreProductItem product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SpareProductDetailsScreen(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loadingInit) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            widget.parentCategory.name,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: _onBack,
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              widget.parentCategory.name,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
            Text(
              '${_stepIndex + 1} / ${_steps.length} — $_stepTitle',
              style: TextStyle(
                fontFamily: 'Cairo',
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
            child: _buildStepBody(),
          ),
          if (_loadingModels)
            Positioned.fill(
              child: ColoredBox(
                color: Theme.of(context).colorScheme.scrim.withValues(alpha: 0.25),
                child: const Center(child: CircularProgressIndicator()),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStepBody() {
    switch (_currentStepKey) {
      case 'car':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _hint('اختر شركة السيارة.'),
            const SizedBox(height: 18),
            SpareDashboardPickGrid(
              items: _carTypes
                  .map(
                    (c) => SparePickItem(
                      id: c.id,
                      label: c.name,
                      imageUrl: _normImg(c.logoUrl),
                    ),
                  )
                  .toList(),
              onPick: _onCarPicked,
            ),
          ],
        );
      case 'model':
        final rows = _distinctModelsForGrid;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _hint('اختر موديل السيارة.'),
            const SizedBox(height: 18),
            if (rows.isEmpty)
              Text(
                'لا توجد موديلات.',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  color: AppTheme.pearlSlate.withValues(alpha: 0.55),
                ),
              )
            else
              SpareDashboardPickGrid(
                items: rows
                    .map(
                      (e) => SparePickItem(
                        id: e.id,
                        label: e.modelName,
                        imageUrl: _normImg(e.imageUrl),
                      ),
                    )
                    .toList(),
                onPick: _onModelPicked,
              ),
          ],
        );
      case 'year':
        final rows = _yearsForModel;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _hint('اختر سنة الصنع من مربعات صغيرة (5 في كل صف)، والنتائج تظهر مباشرة بالأسفل.'),
            const SizedBox(height: 18),
            if (rows.isEmpty)
              Text(
                'لا توجد سنين لهذا الموديل.',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  color: AppTheme.pearlSlate.withValues(alpha: 0.55),
                ),
              )
            else
              Directionality(
                textDirection: TextDirection.rtl,
                child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: rows.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 2.2,
                ),
                itemBuilder: (_, i) {
                  final year = rows[i].yearLabel;
                  final selected = _selectedYear == year;
                  return InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => _onYearPicked(year),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected ? const Color(0xFFDC2626) : Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: selected
                              ? const Color(0xFFDC2626)
                              : Colors.black12,
                        ),
                      ),
                      child: Text(
                        year,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: selected ? Colors.white : AppTheme.pearlSlate,
                        ),
                      ),
                    ),
                  );
                },
              ),
              ),
            const SizedBox(height: 14),
            if (_selectedYear == null)
              Text(
                'اختر سنة لعرض المنتجات.',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  color: AppTheme.pearlSlate.withValues(alpha: 0.7),
                ),
              )
            else if (_loadingYearProducts &&
                _yearFeatured.isEmpty &&
                _yearArrivals.isEmpty &&
                _yearRandom.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(child: CircularProgressIndicator()),
              )
            else ...[
              ProductHorizontalList(
                title: 'منتجات مختارة',
                products: _preview(_yearFeatured),
                onTap: _onTapProduct,
                onMore: _moreAction('منتجات مختارة', _yearFeatured),
              ),
              const SizedBox(height: 14),
              ProductHorizontalList(
                title: 'وصل حديثاً',
                products: _preview(_yearArrivals),
                onTap: _onTapProduct,
                onMore: _moreAction('وصل حديثاً', _yearArrivals),
              ),
              const SizedBox(height: 14),
              ProductHorizontalList(
                title: 'منتجات أخرى',
                products: _preview(_yearRandom),
                onTap: _onTapProduct,
                onMore: _moreAction('منتجات أخرى', _yearRandom),
              ),
            ],
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _hint(String text) {
    return Text(
      text,
      textAlign: TextAlign.right,
      style: TextStyle(
        fontFamily: 'Cairo',
        fontSize: 15,
        height: 1.45,
        color: AppTheme.pearlSlate.withValues(alpha: 0.72),
      ),
    );
  }
}
