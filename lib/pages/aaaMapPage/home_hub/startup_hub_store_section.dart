import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_brand_products_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_parts_store_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_offer_details_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_product_details_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_slider_offers_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_slider_products_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_store_repository.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/brand_slider.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/discount_products_slider.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/product_horizontal_list.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/store_offers_slider.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

/// قسم المتجر المدمج في شاشة البداية — يبدأ من البراندات ثم التخفيضات والمنتجات.
class StartupHubStoreSection extends StatefulWidget {
  const StartupHubStoreSection({super.key});

  @override
  State<StartupHubStoreSection> createState() => StartupHubStoreSectionState();
}

class StartupHubStoreSectionState extends State<StartupHubStoreSection> {
  final SpareStoreRepository _repo = SpareStoreRepository();

  List<SpareBrandItem> _brands = [];
  List<StoreOfferItem> _offers = [];
  List<StoreProductItem> _arrivals = [];
  List<StoreProductItem> _random = [];
  List<StoreProductItem> _discounts = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> reload() => _load();

  Future<void> _load() async {
    final results = await Future.wait([
      _repo.fetchBrands(),
      _repo.fetchDiscountSliderProducts(
        searchText: '',
        category: null,
        carType: null,
        carModelName: null,
        carYear: null,
      ),
      _repo.fetchVisibleOffers(),
      _repo.fetchNewArrivals(
        searchText: '',
        category: null,
        carType: null,
        carModelName: null,
        carYear: null,
      ),
      _repo.fetchRandomPicks(
        searchText: '',
        category: null,
        carType: null,
        carModelName: null,
        carYear: null,
      ),
    ]);
    if (!mounted) return;
    setState(() {
      _brands = results[0] as List<SpareBrandItem>;
      _discounts = results[1] as List<StoreProductItem>;
      _offers = results[2] as List<StoreOfferItem>;
      _arrivals = results[3] as List<StoreProductItem>;
      _random = results[4] as List<StoreProductItem>;
      _loading = false;
    });
  }

  void _onTapBrand(SpareBrandItem brand) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SpareBrandProductsScreen(brand: brand),
      ),
    );
  }

  void _openStore() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const SparePartsStoreScreen(),
      ),
    );
  }

  void _onTapProduct(StoreProductItem product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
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

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 28),
        child: Center(
          child: CircularProgressIndicator(color: AppTheme.pearlElectricBlue),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'متجر قطع الغيار',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w900,
                  fontSize: 17,
                  color: AppTheme.pearlSlate,
                ),
              ),
            ),
            TextButton(
              onPressed: _openStore,
              child: const Text(
                'عرض الكل',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w800,
                  color: AppTheme.pearlElectricBlue,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          'العلامات التجارية',
          textAlign: TextAlign.right,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w800,
            fontSize: 14,
            color: AppTheme.pearlSlate,
          ),
        ),
        const SizedBox(height: 8),
        BrandSlider(brands: _brands, onTapBrand: _onTapBrand),
        const SizedBox(height: 14),
        DiscountProductsSlider(
          title: 'تخفيضات',
          products: _discounts,
          onTap: _onTapProduct,
          onMore: () => _openSliderProducts(
            title: 'تخفيضات',
            products: _discounts,
            showDiscountPrices: true,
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
    );
  }
}
