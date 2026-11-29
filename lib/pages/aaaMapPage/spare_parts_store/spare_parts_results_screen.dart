import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_product_details_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_slider_products_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_store_repository.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/product_horizontal_list.dart';

/// عرض المنتجات بعد اكتمال مسار الفئة → السيارة → الموديل → السنة.
class SparePartsResultsScreen extends StatefulWidget {
  final SpareStoreRepository repository;
  final String categoryName;
  final String? subCategoryName;
  final String carType;
  final String carModelName;
  final String carYear;

  const SparePartsResultsScreen({
    super.key,
    required this.repository,
    required this.categoryName,
    this.subCategoryName,
    required this.carType,
    required this.carModelName,
    required this.carYear,
  });

  @override
  State<SparePartsResultsScreen> createState() => _SparePartsResultsScreenState();
}

class _SparePartsResultsScreenState extends State<SparePartsResultsScreen> {
  static const int _horizontalPreviewCount = 20;

  bool _loading = true;
  List<StoreProductItem> _featured = [];
  List<StoreProductItem> _arrivals = [];
  List<StoreProductItem> _random = [];

  @override
  void initState() {
    super.initState();
    _load();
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

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _featured = [];
      _arrivals = [];
      _random = [];
    });
    final sub = widget.subCategoryName;
    final subArg = (sub != null && sub.isNotEmpty) ? sub : null;

    final featured = widget.repository.fetchFeaturedProducts(
      searchText: '',
      category: widget.categoryName,
      subCategory: subArg,
      carType: widget.carType,
      carModelName: widget.carModelName,
      carYear: widget.carYear,
      onProgress: (soFar) {
        if (!mounted) return;
        setState(() {
          _featured = soFar;
          _loading = false;
        });
      },
    );
    final arrivals = widget.repository.fetchNewArrivals(
      searchText: '',
      category: widget.categoryName,
      subCategory: subArg,
      carType: widget.carType,
      carModelName: widget.carModelName,
      carYear: widget.carYear,
      onProgress: (soFar) {
        if (!mounted) return;
        setState(() {
          _arrivals = soFar;
          _loading = false;
        });
      },
    );
    final random = widget.repository.fetchRandomPicks(
      searchText: '',
      category: widget.categoryName,
      subCategory: subArg,
      carType: widget.carType,
      carModelName: widget.carModelName,
      carYear: widget.carYear,
      onProgress: (soFar) {
        if (!mounted) return;
        setState(() {
          _random = soFar;
          _loading = false;
        });
      },
    );
    final results = await Future.wait<List<StoreProductItem>>([
      featured,
      arrivals,
      random,
    ]);
    if (!mounted) return;
    setState(() {
      _featured = results[0];
      _arrivals = results[1];
      _random = results[2];
      _loading = false;
    });
  }

  List<String> get _summaryChips {
    final c = <String>[widget.categoryName];
    final s = widget.subCategoryName;
    if (s != null && s.isNotEmpty) c.add(s);
    c.add(widget.carType);
    c.add(widget.carModelName);
    c.add(widget.carYear);
    return c;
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
    final showLoader = _loading &&
        _featured.isEmpty &&
        _arrivals.isEmpty &&
        _random.isEmpty;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'نتائج التصفية',
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: showLoader
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    alignment: WrapAlignment.end,
                    children: _summaryChips
                        .map(
                          (t) => Chip(
                            label: Text(
                              t,
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                color: Theme.of(context).colorScheme.onSurface,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  ProductHorizontalList(
                    title: 'منتجات مختارة',
                    products: _preview(_featured),
                    onTap: _onTapProduct,
                    onMore: _moreAction('منتجات مختارة', _featured),
                  ),
                  const SizedBox(height: 14),
                  ProductHorizontalList(
                    title: 'وصل حديثاً',
                    products: _preview(_arrivals),
                    onTap: _onTapProduct,
                    onMore: _moreAction('وصل حديثاً', _arrivals),
                  ),
                  const SizedBox(height: 14),
                  ProductHorizontalList(
                    title: 'منتجات أخرى',
                    products: _preview(_random),
                    onTap: _onTapProduct,
                    onMore: _moreAction('منتجات أخرى', _random),
                  ),
                ],
              ),
            ),
    );
  }
}
