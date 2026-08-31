import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_cart_state.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';
import 'package:juhacar/ramiwork/spare_store_field_values.dart';

/// بطاقة منتج متجر القطع — نفس أبعاد «وصل حديثاً» (عرض ١٥٠).
class SpareStoreProductCard extends StatelessWidget {
  static const double cardWidth = 150;
  static const double cardPadding = 8;
  static const double sectionGap = 6;
  static const double _carFitLineHeight = 16;
  static const int _carFitMaxLines = 2;
  static const Color _cartRed = Color(0xFFFF4343);

  /// ارتفاع البطاقة الكامل داخل القوائم الأفقية (مع هامش بسيط لتفادي overflow).
  static const double listItemHeight = 312;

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
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : cardWidth;
        return Material(
          color: Colors.white,
          elevation: 0,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            splashColor: AppTheme.pearlElectricBlue.withValues(alpha: 0.1),
            onTap: onTap,
            child: SizedBox(
              width: width,
              height: listItemHeight,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _cartRed),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(cardPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: ColoredBox(
                            color: Colors.white,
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
                                    placeholder: (_, __) => const ColoredBox(
                                      color: Colors.white,
                                    ),
                                    errorWidget: (_, __, ___) =>
                                        const ColoredBox(
                                      color: Colors.white,
                                      child: Icon(
                                        Icons.broken_image_outlined,
                                        color: AppTheme.pearlElectricBlue,
                                      ),
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(height: sectionGap),
                      Text(
                        item.productName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 13,
                          height: 1.2,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF111111),
                        ),
                      ),
                      ..._buildCarFitSection(),
                      const SizedBox(height: 4),
                      _buildPrice(),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 36,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            SpareCartState.instance.addProduct(item);
                            ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                              const SnackBar(
                                content: Text('تمت الإضافة إلى السلة'),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            backgroundColor: _cartRed,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'إضافة للسلة',
                            maxLines: 1,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildCarFitSection() {
    final lines = _carCompanyAndModelLines();
    if (lines.isEmpty) return const [];
    final visible = lines.take(_carFitMaxLines).toList();
    return [
      const SizedBox(height: 6),
      Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final line in visible)
                SizedBox(
                  height: _carFitLineHeight,
                  child: Text(
                    line,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 9,
                      height: 1.2,
                      fontWeight: FontWeight.w400,
                      color: AppTheme.pearlSlate.withValues(alpha: 0.92),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ];
  }

  /// سطر للشركات ثم سطر لأنواع السيارات، مفصولين بمسافة.
  List<String> _carCompanyAndModelLines() {
    final companies = splitSlashFieldValues(item.carType);
    final models = splitSlashFieldValues(item.carModelName);
    final lines = <String>[];
    if (companies.isNotEmpty) {
      lines.add(companies.join(' '));
    }
    if (models.isNotEmpty) {
      lines.add(models.join(' '));
    }
    return lines;
  }

  Widget _buildPrice() {
    final hasOld = showDiscountPrices &&
        item.oldPrice != null &&
        item.price != null &&
        item.oldPrice != item.price;

    if (hasOld) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: Text(
              '${item.oldPrice} د.ع',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppTheme.pearlSlate.withValues(alpha: 0.55),
                decoration: TextDecoration.lineThrough,
                decorationThickness: 1.5,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              '${item.price} د.ع',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF111111),
              ),
            ),
          ),
        ],
      );
    }

    if (item.price != null) {
      return Text(
        '${item.price} د.ع',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 16,
          fontWeight: FontWeight.w800,
          color: Color(0xFF111111),
        ),
      );
    }

    return const Text(
      'بدون سعر',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: 'Cairo',
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: Color(0xFF111111),
      ),
    );
  }
}
