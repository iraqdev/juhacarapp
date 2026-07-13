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
            childAspectRatio: 0.92,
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
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
            border: Border.all(
              color: AppTheme.pearlOutline.withValues(alpha: 0.9),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.pearlShadowSoft(),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (hasImage)
                  Positioned.fill(
                    child: CachedNetworkImage(
                      imageUrl: item.imageUrl!,
                      fit: BoxFit.cover,
                      memCacheWidth: 400,
                      memCacheHeight: 400,
                      placeholder: (_, __) => Container(
                        color: AppTheme.pearlSurfaceMuted,
                        child: const Center(
                          child: SizedBox(
                            width: 28,
                            height: 28,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      ),
                      errorWidget: (_, __, ___) => _fallbackBackground(),
                    ),
                  )
                else
                  _fallbackBackground(),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.white.withValues(alpha: 0.92),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 12,
                  child: Text(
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
                      shadows: [
                        Shadow(
                          offset: Offset(0, 1),
                          blurRadius: 4,
                          color: Color(0x66FFFFFF),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fallbackBackground() {
    return Container(
      color: AppTheme.pearlSurfaceMuted,
      alignment: Alignment.center,
      child: Icon(
        Icons.directions_car_filled_rounded,
        size: 48,
        color: AppTheme.pearlSlate.withValues(alpha: 0.22),
      ),
    );
  }
}
