import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/spare_store_product_card.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/spare_store_slider_indicators.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class DiscountProductsSlider extends StatefulWidget {
  final String title;
  final List<StoreProductItem> products;
  final ValueChanged<StoreProductItem> onTap;
  final VoidCallback? onMore;

  const DiscountProductsSlider({
    super.key,
    required this.title,
    required this.products,
    required this.onTap,
    this.onMore,
  });

  @override
  State<DiscountProductsSlider> createState() => _DiscountProductsSliderState();
}

class _DiscountProductsSliderState extends State<DiscountProductsSlider> {
  static const double _cardGap = 10;

  late final PageController _controller;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(
      viewportFraction: 0.44,
      keepPage: true,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    if (widget.products.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _titleRow(primary, showMore: false),
          const SizedBox(height: 10),
          Text(
            'لا توجد منتجات تخفيضات حالياً',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: 'Cairo',
              color: AppTheme.pearlSlate.withValues(alpha: 0.5),
            ),
          ),
        ],
      );
    }

    final items = widget.products.take(10).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _titleRow(primary, showMore: widget.onMore != null),
        const SizedBox(height: 10),
        SizedBox(
          height: SpareStoreProductCard.listItemHeight,
          width: double.infinity,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: PageView.builder(
              controller: _controller,
              padEnds: false,
              itemCount: items.length,
              onPageChanged: (value) {
                setState(() => _index = value);
              },
              itemBuilder: (_, i) {
                final p = items[i];
                return Padding(
                  padding: EdgeInsets.only(
                    left: i < items.length - 1 ? _cardGap : 0,
                  ),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: SpareStoreProductCard(
                      item: p,
                      showDiscountPrices: true,
                      onTap: () => widget.onTap(p),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        if (items.length > 1) ...[
          const SizedBox(height: 8),
          SpareStoreSliderIndicators(
            count: items.length,
            index: _index,
            activeColor: primary,
          ),
        ],
      ],
    );
  }

  Widget _titleRow(Color primary, {required bool showMore}) {
    return Row(
      children: [
        Expanded(
          child: Text(
            widget.title,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w900,
              fontSize: 16,
              color: primary,
            ),
          ),
        ),
        if (showMore)
          TextButton(
            onPressed: widget.onMore,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              'المزيد',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w800,
                fontSize: 13,
                color: AppTheme.pearlElectricBlue,
              ),
            ),
          ),
      ],
    );
  }
}
