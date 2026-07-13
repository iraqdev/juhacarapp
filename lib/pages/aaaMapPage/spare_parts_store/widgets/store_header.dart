import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class StoreHeader extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final List<String> activeChips;
  final ValueChanged<String> onRemoveChip;
  final List<ProductNameSuggestion> suggestions;
  final bool loadingSuggestions;
  final ValueChanged<ProductNameSuggestion>? onSuggestionTap;
  final VoidCallback? onSearchSubmitted;

  const StoreHeader({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.activeChips,
    required this.onRemoveChip,
    this.suggestions = const [],
    this.loadingSuggestions = false,
    this.onSuggestionTap,
    this.onSearchSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final showSuggestions =
        suggestions.isNotEmpty || loadingSuggestions;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 10),
          child: Center(
            child: SizedBox(
              height: 44,
              child: SvgPicture.asset(ImageLinksConstant.logo),
            ),
          ),
        ),
        TextField(
          controller: controller,
          onChanged: onChanged,
          textInputAction: TextInputAction.search,
          onSubmitted: onSearchSubmitted == null
              ? null
              : (_) => onSearchSubmitted!(),
          decoration: InputDecoration(
            hintText: 'ابحث باسم المنتج...',
            hintStyle: TextStyle(
              fontFamily: 'Cairo',
              color: AppTheme.pearlSlate.withValues(alpha: 0.45),
            ),
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: AppTheme.pearlElectricBlue,
            ),
            suffixIcon: loadingSuggestions
                ? const Padding(
                    padding: EdgeInsets.all(12),
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : null,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppTheme.pearlOutline),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppTheme.pearlOutline),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: AppTheme.pearlElectricBlue,
                width: 1.4,
              ),
            ),
          ),
          style: const TextStyle(
            fontFamily: 'Cairo',
            color: AppTheme.pearlSlate,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (showSuggestions)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(top: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.pearlOutline),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.pearlShadowSoft(),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: loadingSuggestions && suggestions.isEmpty
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(
                      child: SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: suggestions.length,
                    separatorBuilder: (_, __) => Divider(
                      height: 1,
                      color: AppTheme.pearlOutline.withValues(alpha: 0.6),
                    ),
                    itemBuilder: (context, index) {
                      final item = suggestions[index];
                      return ListTile(
                        dense: true,
                        onTap: onSuggestionTap == null
                            ? null
                            : () => onSuggestionTap!(item),
                        leading: _SuggestionThumb(imageUrl: item.imageUrl),
                        title: Text(
                          item.productName,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: AppTheme.pearlSlate,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.north_west_rounded,
                          size: 18,
                          color: AppTheme.pearlElectricBlue,
                        ),
                      );
                    },
                  ),
          ),
        if (activeChips.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              children: activeChips
                  .map(
                    (chip) => Chip(
                      deleteIconColor: AppTheme.pearlElectricBlue,
                      label: Text(
                        chip,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          color: AppTheme.pearlSlate,
                        ),
                      ),
                      onDeleted: () => onRemoveChip(chip),
                    ),
                  )
                  .toList(),
            ),
          ),
      ],
    );
  }
}

class _SuggestionThumb extends StatelessWidget {
  final String? imageUrl;

  const _SuggestionThumb({this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final url = imageUrl;
    if (url == null || url.isEmpty) {
      return Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppTheme.pearlSurfaceMuted,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(
          Icons.inventory_2_outlined,
          size: 20,
          color: AppTheme.pearlElectricBlue,
        ),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: 40,
        height: 40,
        child: CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
          errorWidget: (_, __, ___) => const Icon(Icons.broken_image_outlined),
        ),
      ),
    );
  }
}
