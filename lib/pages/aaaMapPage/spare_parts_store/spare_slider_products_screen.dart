import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_product_details_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/spare_products_paged_grid.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

/// كل منتجات سلايد معيّن بعد الضغط على «المزيد» — عرض تدريجي عند التمرير.
class SpareSliderProductsScreen extends StatelessWidget {
  final String title;
  final List<StoreProductItem> products;
  final bool showDiscountPrices;

  const SpareSliderProductsScreen({
    super.key,
    required this.title,
    required this.products,
    this.showDiscountPrices = false,
  });

  void _onTapProduct(BuildContext context, StoreProductItem product) {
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
          title,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: products.isEmpty
          ? const Center(
              child: Text(
                'لا توجد منتجات حالياً',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  color: AppTheme.pearlSlate,
                ),
              ),
            )
          : SpareProductsPagedGrid(
              products: products,
              showDiscountPrices: showDiscountPrices,
              onTap: (p) => _onTapProduct(context, p),
            ),
    );
  }
}
