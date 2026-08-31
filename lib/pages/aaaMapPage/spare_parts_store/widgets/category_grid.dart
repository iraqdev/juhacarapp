import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class CategoryGrid extends StatelessWidget {
  final List<SpareCategoryItem> categories;
  final String? selectedCategory;
  final ValueChanged<SpareCategoryItem> onTapCategory;

  const CategoryGrid({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onTapCategory,
  });

  IconData _iconFor(String name) {
    if (name.contains('تخفيض')) return Icons.local_offer_rounded;
    if (name.contains('بريك') || name.contains('صدر')) {
      return Icons.car_repair_rounded;
    }
    if (name.contains('محرك')) return Icons.settings_rounded;
    if (name.contains('كهرب')) return Icons.bolt_rounded;
    if (name.contains('غيار')) return Icons.build_circle_rounded;
    return Icons.widgets_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 136,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final item = categories[index];
          final selected = selectedCategory == item.name;
          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => onTapCategory(item),
            child: SizedBox(
              width: 96,
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      width: 96,
                      decoration: BoxDecoration(
                        color: selected
                            ? AppTheme.pearlBlue50
                            : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selected
                              ? AppTheme.pearlElectricBlue
                              : AppTheme.pearlOutline,
                          width: selected ? 1.4 : 1,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: item.imageUrl != null &&
                              item.imageUrl!.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: item.imageUrl!,
                              fit: BoxFit.cover,
                              alignment: Alignment.center,
                              width: 96,
                              height: double.infinity,
                              memCacheWidth: 280,
                              memCacheHeight: 280,
                              fadeInDuration:
                                  const Duration(milliseconds: 90),
                              placeholder: (_, __) => Container(
                                color: Colors.white,
                              ),
                              errorWidget: (_, __, ___) => Container(
                                color: Colors.white,
                                child: Icon(
                                  _iconFor(item.name),
                                  color: AppTheme.pearlElectricBlue,
                                  size: 30,
                                ),
                              ),
                            )
                          : Container(
                              color: Colors.white,
                              child: Icon(
                                _iconFor(item.name),
                                color: AppTheme.pearlElectricBlue,
                                size: 30,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w800,
                      fontSize: 10,
                      height: 1.2,
                      color: AppTheme.pearlSlate,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
