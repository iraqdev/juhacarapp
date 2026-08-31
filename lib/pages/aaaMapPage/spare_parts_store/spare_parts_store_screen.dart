import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_brand_products_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_parts_browse_sequence_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_cart_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_cart_state.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_offer_details_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_product_details_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_slider_offers_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_slider_products_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_store_repository.dart';
import 'package:juhacar/ramiwork/spare_store_field_values.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/banner_slider.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/brand_slider.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/category_grid.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/discount_products_slider.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/product_horizontal_list.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/store_offers_slider.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/spare_store_product_card.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/store_header.dart';

class SparePartsStoreScreen extends StatefulWidget {
  const SparePartsStoreScreen({super.key});

  @override
  State<SparePartsStoreScreen> createState() => _SparePartsStoreScreenState();
}

class _SparePartsStoreScreenState extends State<SparePartsStoreScreen> {
  final SpareStoreRepository _repo = SpareStoreRepository();
  final SpareCartState _cart = SpareCartState.instance;
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _productsStartKey = GlobalKey();
  Timer? _debounce;
  Timer? _suggestionDebounce;

  String _searchText = '';
  List<ProductNameSuggestion> _suggestions = [];
  bool _loadingSuggestions = false;
  List<StoreProductItem> _nameSearchResults = [];
  bool _loadingNameSearch = false;

  List<SpareCategoryItem> _categories = [];
  List<StoreBannerItem> _banners = [];
  List<SpareBrandItem> _brands = [];
  List<StoreOfferItem> _offers = [];
  List<StoreProductItem> _arrivals = [];
  List<StoreProductItem> _random = [];
  List<StoreProductItem> _discounts = [];
  final Set<String> _prefetchedUrls = <String>{};
  bool _loading = true;
  bool _isRefreshing = false;
  bool _loadingAdvancedFilterOptions = false;

  /// يظهر حقل البحث فقط بعد الضغط على زر «بحث».
  bool _showTextSearchPanel = false;

  /// يظهر صندوق الفلتر المتقدم فقط بعد الضغط على زر «فلتر».
  bool _showAdvancedFilterPanel = false;

  String? _selectedFilterCategory;
  String? _selectedFilterBrand;
  String? _selectedFilterModel;
  String? _selectedFilterYear;

  String? _appliedFilterCategory;
  String? _appliedFilterBrand;
  String? _appliedFilterModel;
  String? _appliedFilterYear;

  List<String> _advancedBrands = [];
  List<String> _advancedModels = [];
  List<String> _advancedYears = [];

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _suggestionDebounce?.cancel();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    final firstLoad = _categories.isEmpty &&
        _banners.isEmpty &&
        _brands.isEmpty &&
        _offers.isEmpty &&
        _arrivals.isEmpty &&
        _random.isEmpty;
    if (mounted) {
      setState(() {
        if (firstLoad) {
          _loading = true;
        } else {
          _isRefreshing = true;
        }
      });
    }
    final categoriesFuture = _repo.fetchCategoriesWithProducts();
    final bannersFuture = _repo.fetchBanners();
    final brandsFuture = _repo.fetchBrands();
    final offersFuture = _repo.fetchVisibleOffers();
    final arrivalsFuture = _repo.fetchNewArrivals(
      searchText: _searchText,
      category: _appliedFilterCategory,
      carType: null,
      carModelName: null,
      carYear: null,
    );
    final randomFuture = _repo.fetchRandomPicks(
      searchText: _searchText,
      category: _appliedFilterCategory,
      carType: null,
      carModelName: null,
      carYear: null,
    );
    final discountsFuture = _repo.fetchDiscountSliderProducts(
      searchText: _searchText,
      category: _appliedFilterCategory,
      carType: _appliedFilterBrand,
      carModelName: _appliedFilterModel,
      carYear: _appliedFilterYear,
    );

    final results = await Future.wait([
      categoriesFuture,
      bannersFuture,
      brandsFuture,
      offersFuture,
      arrivalsFuture,
      randomFuture,
      discountsFuture,
    ]);

    if (!mounted) return;
    setState(() {
      _categories = results[0] as List<SpareCategoryItem>;
      _banners = results[1] as List<StoreBannerItem>;
      _brands = results[2] as List<SpareBrandItem>;
      _offers = results[3] as List<StoreOfferItem>;
      _arrivals = _applyAdvancedPostFilters(results[4] as List<StoreProductItem>);
      _random = _applyAdvancedPostFilters(results[5] as List<StoreProductItem>);
      _discounts = _applyAdvancedPostFilters(results[6] as List<StoreProductItem>);
      _loading = false;
      _isRefreshing = false;
    });
    await _loadAdvancedFilterOptions();
    await _loadNameSearchResults();
    _prefetchVisibleImages();
  }

  Future<void> _loadNameSearchResults() async {
    final q = _searchText.trim();
    if (q.isEmpty) {
      if (!mounted) return;
      setState(() {
        _nameSearchResults = [];
        _loadingNameSearch = false;
      });
      return;
    }
    if (mounted) {
      setState(() => _loadingNameSearch = true);
    }
    final results = await _repo.fetchProductsByNameSearch(q);
    if (!mounted) return;
    setState(() {
      _nameSearchResults = _applyAdvancedPostFilters(results);
      _loadingNameSearch = false;
    });
  }

  Future<void> _loadSuggestions(String value) async {
    final q = value.trim();
    if (q.length < 2) {
      if (!mounted) return;
      setState(() {
        _suggestions = [];
        _loadingSuggestions = false;
      });
      return;
    }
    if (mounted) {
      setState(() => _loadingSuggestions = true);
    }
    final items = await _repo.fetchProductNameSuggestions(q);
    if (!mounted) return;
    setState(() {
      _suggestions = items;
      _loadingSuggestions = false;
    });
  }

  void _onSearchChanged(String value) {
    _suggestionDebounce?.cancel();
    _suggestionDebounce = Timer(const Duration(milliseconds: 180), () {
      _loadSuggestions(value);
    });

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      setState(() {
        _searchText = value.trim();
      });
      _loadAll();
    });
  }

  void _onSuggestionSelected(ProductNameSuggestion suggestion) {
    _searchController.text = suggestion.productName;
    _searchController.selection = TextSelection.collapsed(
      offset: suggestion.productName.length,
    );
    setState(() {
      _searchText = suggestion.productName.trim();
      _suggestions = [];
      _loadingSuggestions = false;
    });
    _loadAll();
  }

  void _submitSearch() {
    final value = _searchController.text.trim();
    setState(() {
      _searchText = value;
      _suggestions = [];
      _loadingSuggestions = false;
    });
    _loadAll();
  }

  Future<void> _prefetchVisibleImages() async {
    if (!mounted) return;
    final urls = <String>[];
    void addIfValid(String? url) {
      if (url == null || url.isEmpty) return;
      if (_prefetchedUrls.contains(url)) return;
      urls.add(url);
    }

    for (final o in _offers) {
      addIfValid(o.imageUrl);
    }
    for (final p in _arrivals) {
      addIfValid(p.imageUrl);
      for (final u in p.imageUrls) {
        addIfValid(u);
      }
    }
    for (final p in _random) {
      addIfValid(p.imageUrl);
      for (final u in p.imageUrls) {
        addIfValid(u);
      }
    }
    for (final b in _banners) {
      addIfValid(b.imageUrl);
    }
    for (final c in _categories) {
      addIfValid(c.imageUrl);
    }

    final toPrefetch = urls.take(50).toList();
    for (final url in toPrefetch) {
      if (!mounted) return;
      unawaited(
        precacheImage(CachedNetworkImageProvider(url), context)
            .then((_) => _prefetchedUrls.add(url))
            .catchError((_) => false),
      );
    }
  }

  List<StoreProductItem> _applyAdvancedPostFilters(List<StoreProductItem> items) {
    String norm(String s) =>
        s.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
    String normYear(String s) {
      var y = s.trim();
      if (y.endsWith('.0')) y = y.substring(0, y.length - 2);
      return y;
    }

    return items.where((p) {
      if (_appliedFilterBrand != null &&
          _appliedFilterBrand!.isNotEmpty &&
          !spareMultiFieldMatches(_appliedFilterBrand, p.carType)) {
        return false;
      }
      if (_appliedFilterModel != null &&
          _appliedFilterModel!.isNotEmpty &&
          !spareMultiFieldMatches(_appliedFilterModel, p.carModelName)) {
        return false;
      }
      if (_appliedFilterYear != null &&
          _appliedFilterYear!.isNotEmpty &&
          !spareMultiYearMatches(_appliedFilterYear, p.carYear)) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<void> _loadAdvancedFilterOptions() async {
    if (!mounted) return;
    setState(() {
      _loadingAdvancedFilterOptions = true;
    });
    final options = await _repo.fetchFilterOptionsFromProducts(
      category: _selectedFilterCategory,
      carType: _selectedFilterBrand,
      carModel: _selectedFilterModel,
    );
    if (!mounted) return;

    setState(() {
      _advancedBrands = options.carTypes;
      _advancedModels = options.carModels;
      _advancedYears = options.years;

      if (_selectedFilterBrand != null &&
          !_advancedBrands.contains(_selectedFilterBrand)) {
        _selectedFilterBrand = null;
      }
      if (_selectedFilterModel != null &&
          !_advancedModels.contains(_selectedFilterModel)) {
        _selectedFilterModel = null;
      }
      if (_selectedFilterYear != null &&
          !_advancedYears.contains(_selectedFilterYear)) {
        _selectedFilterYear = null;
      }
      _loadingAdvancedFilterOptions = false;
    });
  }

  Future<void> _applyFilterOnly() async {
    setState(() {
      _appliedFilterCategory = _selectedFilterCategory;
      _appliedFilterBrand = _selectedFilterBrand;
      _appliedFilterModel = _selectedFilterModel;
      _appliedFilterYear = _selectedFilterYear;
    });
    await _loadAll();
    _scrollToProductsSection();
  }

  Future<void> _applySearchAndFilter() async {
    setState(() {
      _searchText = _searchController.text.trim();
      _appliedFilterCategory = _selectedFilterCategory;
      _appliedFilterBrand = _selectedFilterBrand;
      _appliedFilterModel = _selectedFilterModel;
      _appliedFilterYear = _selectedFilterYear;
      _suggestions = [];
      _loadingSuggestions = false;
    });
    await _loadAll();
    _scrollToProductsSection();
  }

  void _scrollToProductsSection() {
    final context = _productsStartKey.currentContext;
    if (context == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
        alignment: 0.08,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'متجر قطع الغيار',
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          AnimatedBuilder(
            animation: _cart,
            builder: (_, __) {
              final count = _cart.totalItems;
              return Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const SpareCartScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart_outlined),
                  ),
                  if (count > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$count',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                RefreshIndicator(
                  onRefresh: _loadAll,
                  child: ListView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(14, 8, 14, 20),
                children: [
                  _buildSearchFilterTriggerRow(),
                  const SizedBox(height: 10),
                  if (_showTextSearchPanel) ...[
                    StoreHeader(
                      controller: _searchController,
                      onChanged: _onSearchChanged,
                      activeChips: const [],
                      onRemoveChip: (_) {},
                      suggestions: _suggestions,
                      loadingSuggestions: _loadingSuggestions,
                      onSuggestionTap: _onSuggestionSelected,
                      onSearchSubmitted: _submitSearch,
                    ),
                    const SizedBox(height: 14),
                    if (_searchText.isNotEmpty) ...[
                      _buildNameSearchResultsSection(),
                      const SizedBox(height: 14),
                    ],
                  ],
                  CategoryGrid(
                    categories: _categories,
                    selectedCategory: null,
                    onTapCategory: (item) {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              SparePartsBrowseSequenceScreen(parentCategory: item),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  if (_showAdvancedFilterPanel) ...[
                    _buildAdvancedFilterBox(),
                    const SizedBox(height: 12),
                  ],
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: BannerSlider(banners: _banners),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'العلامات التجارية',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w900,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  BrandSlider(brands: _brands, onTapBrand: _onTapBrand),
                  const SizedBox(height: 14),
                  KeyedSubtree(
                    key: _productsStartKey,
                    child: DiscountProductsSlider(
                      title: 'تخفيضات',
                      products: _discounts,
                      onTap: _onTapProduct,
                      onMore: () => _openSliderProducts(
                        title: 'تخفيضات',
                        products: _discounts,
                        showDiscountPrices: true,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  StoreOffersSlider(
                    offers: _offers,
                    onTap: _onTapOffer,
                    onMore: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => SpareSliderOffersScreen(offers: _offers),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  ProductHorizontalList(
                    title: 'وصل حديثاً',
                    products: _arrivals,
                    onTap: _onTapProduct,
                    showIndicators: true,
                    onMore: () => _openSliderProducts(
                      title: 'وصل حديثاً',
                      products: _arrivals,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ProductHorizontalList(
                    title: 'منتجات عشوائية',
                    products: _random,
                    onTap: _onTapProduct,
                    onMore: () => _openSliderProducts(
                      title: 'منتجات عشوائية',
                      products: _random,
                    ),
                  ),
                ],
              ),
                ),
                if (_isRefreshing)
                  const Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: LinearProgressIndicator(minHeight: 2),
                  ),
              ],
            ),
    );
  }

  Widget _buildNameSearchResultsSection() {
    final primary = Theme.of(context).colorScheme.primary;
    if (_loadingNameSearch) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'نتائج البحث: «$_searchText»',
          textAlign: TextAlign.right,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w900,
            color: primary,
          ),
        ),
        const SizedBox(height: 10),
        if (_nameSearchResults.isEmpty)
          Text(
            'لا توجد منتجات بهذا الاسم',
            style: TextStyle(
              fontFamily: 'Cairo',
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.55),
            ),
          )
        else
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.end,
            children: _nameSearchResults
                .map(
                  (p) => SizedBox(
                    width: SpareStoreProductCard.cardWidth,
                    height: SpareStoreProductCard.listItemHeight,
                    child: SpareStoreProductCard(
                      item: p,
                      onTap: () => _onTapProduct(p),
                    ),
                  ),
                )
                .toList(),
          ),
      ],
    );
  }

  Widget _buildSearchFilterTriggerRow() {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _showTextSearchPanel = !_showTextSearchPanel;
                });
              },
              icon: Icon(
                _showTextSearchPanel ? Icons.expand_less : Icons.search,
              ),
              label: Text(
                _showTextSearchPanel ? 'إخفاء البحث' : 'بحث',
                style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _showAdvancedFilterPanel = !_showAdvancedFilterPanel;
                });
              },
              icon: Icon(
                _showAdvancedFilterPanel ? Icons.expand_less : Icons.tune,
              ),
              label: Text(
                _showAdvancedFilterPanel ? 'إخفاء الفلتر' : 'فلتر',
                style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onTapBrand(SpareBrandItem brand) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SpareBrandProductsScreen(brand: brand),
      ),
    );
  }

  void _onTapProduct(StoreProductItem product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SpareProductDetailsScreen(product: product),
      ),
    );
  }

  void _onTapOffer(StoreOfferItem offer) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SpareOfferDetailsScreen(offer: offer),
      ),
    );
  }

  void _openSliderProducts({
    required String title,
    required List<StoreProductItem> products,
    bool showDiscountPrices = false,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SpareSliderProductsScreen(
          title: title,
          products: products,
          showDiscountPrices: showDiscountPrices,
        ),
      ),
    );
  }

  Widget _buildAdvancedFilterBox() {
    final categoryNames = _categories.map((c) => c.name).toList();
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'بحث متقدم',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w900,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            isExpanded: true,
            value: categoryNames.contains(_selectedFilterCategory)
                ? _selectedFilterCategory
                : null,
            decoration: const InputDecoration(
              labelText: 'فئة المنتج',
              border: OutlineInputBorder(),
            ),
            items: [
              const DropdownMenuItem<String>(
                value: null,
                child: Text(
                  'كل فئات المنتج',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              ...categoryNames.map(
                (name) => DropdownMenuItem<String>(
                  value: name,
                  child: Text(
                    name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ),
            ],
            onChanged: (value) async {
              setState(() {
                _selectedFilterCategory = value;
                _selectedFilterBrand = null;
                _selectedFilterModel = null;
                _selectedFilterYear = null;
              });
              await _loadAdvancedFilterOptions();
            },
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            isExpanded: true,
            value: _advancedBrands.contains(_selectedFilterBrand)
                ? _selectedFilterBrand
                : null,
            decoration: const InputDecoration(
              labelText: 'شركة السيارة',
              border: OutlineInputBorder(),
            ),
            items: [
              const DropdownMenuItem<String>(
                value: null,
                child: Text(
                  'كل الشركات',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              ..._advancedBrands.map(
                (name) => DropdownMenuItem<String>(
                  value: name,
                  child: Text(
                    name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ),
            ],
            onChanged: (value) async {
              setState(() {
                _selectedFilterBrand = value;
                _selectedFilterModel = null;
                _selectedFilterYear = null;
              });
              await _loadAdvancedFilterOptions();
            },
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            isExpanded: true,
            value: _advancedModels.contains(_selectedFilterModel)
                ? _selectedFilterModel
                : null,
            decoration: const InputDecoration(
              labelText: 'موديل السيارة',
              border: OutlineInputBorder(),
            ),
            items: [
              const DropdownMenuItem<String>(
                value: null,
                child: Text(
                  'كل موديلات السيارة',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              ..._advancedModels.map(
                (name) => DropdownMenuItem<String>(
                  value: name,
                  child: Text(
                    name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ),
            ],
            onChanged: (value) async {
              setState(() {
                _selectedFilterModel = value;
                _selectedFilterYear = null;
              });
              await _loadAdvancedFilterOptions();
            },
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            isExpanded: true,
            value: _advancedYears.contains(_selectedFilterYear)
                ? _selectedFilterYear
                : null,
            decoration: const InputDecoration(
              labelText: 'السنة',
              border: OutlineInputBorder(),
            ),
            items: [
              const DropdownMenuItem<String>(
                value: null,
                child: Text(
                  'كل السنين',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              ..._advancedYears.map(
                (name) => DropdownMenuItem<String>(
                  value: name,
                  child: Text(
                    name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ),
            ],
            onChanged: (value) {
              setState(() {
                _selectedFilterYear = value;
              });
            },
          ),
          const SizedBox(height: 10),
          if (_loadingAdvancedFilterOptions)
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: LinearProgressIndicator(minHeight: 2),
            ),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _applyFilterOnly,
                  icon: const Icon(Icons.filter_alt_outlined),
                  label: const Text('تصفية الفلتر'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _applySearchAndFilter,
                  icon: const Icon(Icons.search),
                  label: const Text('بحث'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
