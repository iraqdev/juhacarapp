import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/banner_slider.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class SpareStoreOfferCard extends StatelessWidget {
  static const double bannerHeight = BannerSlider.sliderHeight;

  final StoreOfferItem item;
  final VoidCallback onTap;

  const SpareStoreOfferCard({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final url = item.imageUrl.trim();
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: bannerHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFFFF4343),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: url.isEmpty
                ? Container(
                    color: Colors.white,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.local_offer_outlined,
                      color: AppTheme.pearlElectricBlue,
                    ),
                  )
                : CachedNetworkImage(
                    imageUrl: url,
                    width: double.infinity,
                    height: bannerHeight,
                    fit: BoxFit.cover,
                    fadeInDuration: const Duration(milliseconds: 100),
                    placeholder: (_, __) => Container(
                      color: Colors.white,
                    ),
                    errorWidget: (_, __, ___) => Container(
                      color: Colors.white,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.broken_image_outlined,
                        color: AppTheme.pearlElectricBlue,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
