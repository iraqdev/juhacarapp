import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class BannerSlider extends StatelessWidget {
  final List<StoreBannerItem> banners;
  final double height;

  const BannerSlider({
    super.key,
    required this.banners,
    this.height = 140,
  });

  @override
  Widget build(BuildContext context) {
    if (banners.isEmpty) return const SizedBox.shrink();
    return CarouselSlider(
      items: banners
          .map(
            (b) {
              final url = b.imageUrl.trim();
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: AppTheme.pearlElectricBlue.withValues(alpha: 0.28),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.pearlShadowSoft(),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: url.isEmpty
                      ? Container(
                          color: AppTheme.pearlSurfaceMuted,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.image_not_supported_outlined,
                            color: AppTheme.pearlElectricBlue,
                          ),
                        )
                      : CachedNetworkImage(
                          imageUrl: url,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          fadeInDuration: const Duration(milliseconds: 100),
                          placeholder: (_, __) => Container(
                            color: AppTheme.pearlSurfaceMuted,
                          ),
                          errorWidget: (_, __, ___) => Container(
                            color: AppTheme.pearlSurfaceMuted,
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.image_not_supported_outlined,
                              color: AppTheme.pearlElectricBlue,
                            ),
                          ),
                        ),
                ),
              );
            },
          )
          .toList(),
      options: CarouselOptions(
        height: height,
        autoPlay: true,
        viewportFraction: 1,
        autoPlayInterval: const Duration(seconds: 4),
      ),
    );
  }
}
