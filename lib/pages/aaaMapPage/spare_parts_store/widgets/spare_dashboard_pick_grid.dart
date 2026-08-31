import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

/// بطاقة مربعة لاختيار عنصر مع صورة خلفية من الداش (Firestore).
class SpareDashboardPickGrid extends StatelessWidget {
  final List<SparePickItem> items;
  final void Function(SparePickItem item) onPick;
  final int crossAxisCount;

  const SpareDashboardPickGrid({
    super.key,
    required this.items,
    required this.onPick,
    this.crossAxisCount = 2,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        final n = w > 520 ? 3 : crossAxisCount;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: n,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.74,
          ),
          itemCount: items.length,
          itemBuilder: (context, i) {
            return SpareDashboardPickTile(
              item: items[i],
              onTap: () => onPick(items[i]),
            );
          },
        );
      },
    );
  }
}

class SparePickItem {
  final String id;
  final String label;
  final String? imageUrl;

  const SparePickItem({
    required this.id,
    required this.label,
    this.imageUrl,
  });
}

class SpareDashboardPickTile extends StatelessWidget {
  final SparePickItem item;
  final VoidCallback onTap;

  const SpareDashboardPickTile({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage =
        item.imageUrl != null && item.imageUrl!.trim().isNotEmpty;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            Expanded(
              child: Ink(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  border: Border.all(
                    color: AppTheme.pearlOutline.withValues(alpha: 0.9),
                    width: 1,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: hasImage
                      ? CachedNetworkImage(
                          imageUrl: item.imageUrl!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          memCacheWidth: 400,
                          memCacheHeight: 400,
                          placeholder: (_, __) => Container(
                            color: Colors.white,
                            child: const Center(
                              child: SizedBox(
                                width: 28,
                                height: 28,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                          ),
                          errorWidget: (_, __, ___) => _fallbackBackground(),
                        )
                      : _fallbackBackground(),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w900,
                fontSize: 14,
                height: 1.2,
                color: AppTheme.pearlSlate,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fallbackBackground() {
    return Container(
      color: Colors.white,
      alignment: Alignment.center,
      child: Icon(
        Icons.directions_car_filled_rounded,
        size: 48,
        color: AppTheme.pearlSlate.withValues(alpha: 0.22),
      ),
    );
  }
}
