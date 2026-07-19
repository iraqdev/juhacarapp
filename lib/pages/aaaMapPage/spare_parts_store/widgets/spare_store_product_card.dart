import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

/// بطاقة منتج متجر القطع — نفس أبعاد «وصل حديثاً» (عرض ١٥٠).
class SpareStoreProductCard extends StatelessWidget {
  static const double cardWidth = 150;
  static const double cardPadding = 8;
  static const double sectionGap = 4;
  static const double priceRowHeight = 26;

  /// ارتفاع البطاقة الكامل داخل القوائم الأفقية (مع هامش بسيط لتفادي overflow).
  static const double listItemHeight = 210;

  final StoreProductItem item;
  final VoidCallback onTap;
  final bool showDiscountPrices;

  const SpareStoreProductCard({
    super.key,
    required this.item,
    required this.onTap,
    this.showDiscountPrices = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 0,
      shadowColor: AppTheme.pearlShadowSoft(),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        splashColor: AppTheme.pearlElectricBlue.withValues(alpha: 0.1),
        onTap: onTap,
        child: SizedBox(
          width: cardWidth,
          height: listItemHeight,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.pearlOutline),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.pearlShadowSoft(),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(cardPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: 57,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: ColoredBox(
                        color: AppTheme.pearlSurfaceMuted,
                        child: item.imageUrl.trim().isEmpty
                            ? const Center(
                                child: Icon(
                                  Icons.broken_image_outlined,
                                  color: AppTheme.pearlElectricBlue,
                                ),
                              )
                            : CachedNetworkImage(
                                imageUrl: item.imageUrl,
                                fit: BoxFit.contain,
                                alignment: Alignment.center,
                                fadeInDuration:
                                    const Duration(milliseconds: 90),
                                placeholderFadeInDuration:
                                    const Duration(milliseconds: 60),
                                placeholder: (_, __) => Container(
                                  color: AppTheme.pearlSurfaceMuted,
                                ),
                                errorWidget: (_, __, ___) => Container(
                                  color: AppTheme.pearlSurfaceMuted,
                                  child: const Icon(
                                    Icons.broken_image_outlined,
                                    color: AppTheme.pearlElectricBlue,
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: sectionGap),
                  Expanded(
                    flex: 20,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        item.productName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 13,
                          height: 1.2,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.pearlSlate,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: priceRowHeight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: _buildPriceChip(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPriceChip() {
    final hasOld = showDiscountPrices &&
        item.oldPrice != null &&
        item.price != null &&
        item.oldPrice != item.price;

    if (hasOld) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${item.oldPrice} د.ع',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppTheme.pearlSlate.withValues(alpha: 0.65),
              decoration: TextDecoration.lineThrough,
              decorationThickness: 1.5,
            ),
          ),
          const SizedBox(width: 6),
          _currentPriceChip(),
        ],
      );
    }

    if (item.price != null) {
      return _currentPriceChip();
    }

    return const Text(
      'بدون سعر',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: 'Cairo',
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppTheme.pearlSlate,
      ),
    );
  }

  Widget _currentPriceChip() {
    return Container(
      constraints: BoxConstraints(maxWidth: cardWidth - (cardPadding * 2)),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppTheme.pearlBlue50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppTheme.pearlElectricBlue.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        '${item.price} د.ع',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 12,
          fontWeight: FontWeight.w800,
          color: showDiscountPrices
              ? const Color(0xFFDC2626)
              : AppTheme.pearlBlue700,
        ),
      ),
    );
  }
}
