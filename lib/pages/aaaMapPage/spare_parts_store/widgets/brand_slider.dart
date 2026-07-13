import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class BrandSlider extends StatelessWidget {
  final List<SpareBrandItem> brands;
  final ValueChanged<SpareBrandItem>? onTapBrand;

  const BrandSlider({
    super.key,
    required this.brands,
    this.onTapBrand,
  });

  @override
  Widget build(BuildContext context) {
    if (brands.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 78,
      width: double.infinity,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.zero,
          itemCount: brands.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final b = brands[i];
          return InkWell(
            onTap: onTapBrand == null ? null : () => onTapBrand!(b),
            borderRadius: BorderRadius.circular(12),
            child: Column(
              children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(
                    color: AppTheme.pearlElectricBlue.withValues(alpha: 0.35),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.pearlShadowSoft(),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.transparent,
                  backgroundImage:
                      (b.logoUrl ?? '').isNotEmpty ? NetworkImage(b.logoUrl!) : null,
                  child: (b.logoUrl ?? '').isEmpty
                      ? const Icon(
                          Icons.business_center_rounded,
                          color: AppTheme.pearlElectricBlue,
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                width: 56,
                child: Text(
                  b.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11,
                    color: AppTheme.pearlSlate,
                  ),
                ),
              ),
            ],
            ),
          );
        },
      ),
      ),
    );
  }
}
