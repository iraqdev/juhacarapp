import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/spare_store_offer_card.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/spare_store_slider_indicators.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class StoreOffersSlider extends StatefulWidget {
  final List<StoreOfferItem> offers;
  final ValueChanged<StoreOfferItem> onTap;
  final VoidCallback? onMore;

  const StoreOffersSlider({
    super.key,
    required this.offers,
    required this.onTap,
    this.onMore,
  });

  @override
  State<StoreOffersSlider> createState() => _StoreOffersSliderState();
}

class _StoreOffersSliderState extends State<StoreOffersSlider> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'عروض',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  color: primary,
                ),
              ),
            ),
            if (widget.onMore != null && widget.offers.isNotEmpty)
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
        ),
        const SizedBox(height: 10),
        if (widget.offers.isEmpty)
          Text(
            'لا توجد عروض حالياً',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: 'Cairo',
              color: AppTheme.pearlSlate.withValues(alpha: 0.5),
            ),
          )
        else ...[
          CarouselSlider(
            items: widget.offers
                .map(
                  (o) => SpareStoreOfferCard(
                    item: o,
                    onTap: () => widget.onTap(o),
                  ),
                )
                .toList(),
            options: CarouselOptions(
              height: SpareStoreOfferCard.bannerHeight,
              autoPlay: widget.offers.length > 1,
              viewportFraction: 1,
              autoPlayInterval: const Duration(seconds: 4),
              onPageChanged: (i, _) => setState(() => _index = i),
            ),
          ),
          if (widget.offers.length > 1) ...[
            const SizedBox(height: 8),
            SpareStoreSliderIndicators(
              count: widget.offers.length,
              index: _index,
              activeColor: primary,
            ),
          ],
        ],
      ],
    );
  }
}
