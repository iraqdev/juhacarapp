import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_product_details_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_store_repository.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/spare_store_product_card.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

/// منتجات براند معيّن بعد الضغط على شعار البراند.
class SpareBrandProductsScreen extends StatefulWidget {
  final SpareBrandItem brand;

  const SpareBrandProductsScreen({super.key, required this.brand});

  @override
  State<SpareBrandProductsScreen> createState() =>
      _SpareBrandProductsScreenState();
}

class _SpareBrandProductsScreenState extends State<SpareBrandProductsScreen> {
  final SpareStoreRepository _repo = SpareStoreRepository();
  List<StoreProductItem> _products = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final items = await _repo.fetchProductsByBrand(widget.brand.name);
    if (!mounted) return;
    setState(() {
      _products = items;
      _loading = false;
    });
  }

  void _onTapProduct(StoreProductItem product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SpareProductDetailsScreen(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          widget.brand.name,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: _products.isEmpty
                  ? ListView(
                      children: const [
                        SizedBox(height: 80),
                        Center(
                          child: Text(
                            'لا توجد منتجات لهذا البراند حالياً',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              color: AppTheme.pearlSlate,
                            ),
                          ),
                        ),
                      ],
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        mainAxisExtent: SpareStoreProductCard.listItemHeight,
                      ),
                      itemCount: _products.length,
                      itemBuilder: (_, i) {
                        final p = _products[i];
                        return SpareStoreProductCard(
                          item: p,
                          showDiscountPrices: true,
                          onTap: () => _onTapProduct(p),
                        );
                      },
                    ),
            ),
    );
  }
}
