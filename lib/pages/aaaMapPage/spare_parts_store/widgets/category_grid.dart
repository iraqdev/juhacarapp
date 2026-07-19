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
      height: 110,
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
            child: Container(
              width: 96,
              decoration: BoxDecoration(
                color: selected
                    ? AppTheme.pearlBlue50
                    : Colors.white.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: selected
                      ? AppTheme.pearlElectricBlue
                      : AppTheme.pearlOutline,
                  width: selected ? 1.4 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.pearlShadowSoft(),
                    blurRadius: selected ? 14 : 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (item.imageUrl != null && item.imageUrl!.isNotEmpty)
                    CachedNetworkImage(
                      imageUrl: item.imageUrl!,
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
                      memCacheWidth: 280,
                      memCacheHeight: 280,
                      fadeInDuration: const Duration(milliseconds: 90),
                      placeholder: (_, __) => Container(
                        color: AppTheme.pearlSurfaceMuted,
                      ),
                      errorWidget: (_, __, ___) => Container(
                        color: AppTheme.pearlSurfaceMuted,
                        child: Icon(
                          _iconFor(item.name),
                          color: AppTheme.pearlElectricBlue,
                          size: 30,
                        ),
                      ),
                    )
                  else
                    Container(
                      color: AppTheme.pearlSurfaceMuted,
                      child: Icon(
                        _iconFor(item.name),
                        color: AppTheme.pearlElectricBlue,
                        size: 30,
                      ),
                    ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.transparent,
                          Colors.white.withValues(alpha: 0.55),
                          Colors.white.withValues(alpha: 0.92),
                        ],
                        stops: const [0.0, 0.45, 0.72, 1.0],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(6, 6, 6, 8),
                      child: Text(
                        item.name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                          color: AppTheme.pearlSlate,
                        ),
                      ),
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
