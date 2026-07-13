import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/PostDetailsScreen.dart';
import 'package:juhacar/ramiwork/app_theme/app_design_tokens.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class CarGridCard extends StatefulWidget {
  final CoreMainModel coreItem;
  final String token;

  const CarGridCard({
    super.key,
    required this.coreItem,
    required this.token,
  });

  @override
  State<CarGridCard> createState() => _CarGridCardState();
}

class _CarGridCardState extends State<CarGridCard> {
  /// لون النص المائل للأحمر من `assets/images/appLogo.svg` (fill="#FF4343").
  static const Color _logoAccentRed = Color(0xFFFF4343);

  bool _focused = false;
  int _imageCandidateIndex = 0;
  String _currentImageKey = '';

  List<String> _buildImageCandidates(String rawFilenameOrUrl) {
    final raw = rawFilenameOrUrl.trim();
    if (raw.isEmpty) return const [];
    if (raw.startsWith('http://') || raw.startsWith('https://')) {
      return [raw];
    }

    final normalized = raw.replaceAll('\\', '/');
    final parts = normalized.split('/');
    final base = parts.isNotEmpty ? parts.last : normalized;

    final candidates = <String>[
      firebaseUploadPublicUrl(normalized),
      firebaseUploadPublicUrl(base),
      firebaseUploadPublicUrl('cars_ads/$base'),
      firebaseUploadPublicUrl('uploads/cars_ads/$base'),
    ];

    // keep order + remove duplicates
    final unique = <String>{};
    return candidates.where((url) => unique.add(url)).toList();
  }

  void _resetImageStateIfNeeded(String imageKey) {
    if (_currentImageKey != imageKey) {
      _currentImageKey = imageKey;
      _imageCandidateIndex = 0;
    }
  }

  Widget _buildStorageImage(List<String> urls) {
    if (urls.isEmpty) {
      return ColoredBox(
        color: AppTheme.pearlSurfaceMuted,
        child: Icon(
          Icons.directions_car_rounded,
          size: 40,
          color: AppTheme.pearlSlate.withValues(alpha: 0.25),
        ),
      );
    }

    final safeIndex = _imageCandidateIndex.clamp(0, urls.length - 1);
    final currentUrl = urls[safeIndex];
    return Image.network(
      currentUrl,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return ColoredBox(
          color: AppTheme.pearlSurfaceMuted,
          child: const Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        if (safeIndex < urls.length - 1) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            setState(() {
              _imageCandidateIndex = safeIndex + 1;
            });
          });
          return ColoredBox(
            color: AppTheme.pearlSurfaceMuted,
            child: const SizedBox.expand(),
          );
        }
        return ColoredBox(
          color: AppTheme.pearlSurfaceMuted,
          child: Icon(
            Icons.broken_image_outlined,
            size: 34,
            color: AppTheme.pearlSlate.withValues(alpha: 0.4),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final mediaList = widget.coreItem.ListMedia ?? [];
    final hasValidImage = mediaList.any((m) =>
        m.ViewerType.toString() == 'Image' &&
        m.MediaPath?.filename?.isNotEmpty == true);

    String rawImageFilename = '';
    if (hasValidImage) {
      final imageMedia = mediaList.firstWhere((m) =>
          m.ViewerType.toString() == 'Image' &&
          m.MediaPath!.filename!.isNotEmpty);
      rawImageFilename = imageMedia.MediaPath!.filename!.toString();
    }
    _resetImageStateIfNeeded(rawImageFilename);
    final imageCandidates = _buildImageCandidates(rawImageFilename);

    final priceText = widget.coreItem.PriceVal != null &&
            widget.coreItem.PriceVal! > 0
        ? (widget.coreItem.ShowPrice == 'private'
            ? 'السعر خاص'
            : '${widget.coreItem.PriceVal!.toInt()} ${widget.coreItem.currencyType}')
        : 'السعر خاص';
    final titleText = widget.coreItem.Title.toString().trim().isEmpty
        ? 'بدون عنوان'
        : widget.coreItem.Title.toString().trim();
    final descriptionText = widget.coreItem.Description.toString().trim();

    return Focus(
      onFocusChange: (f) => setState(() => _focused = f),
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => PostDetailsScreen(
              CoreId: widget.coreItem.id.toString(),
            ),
          ));
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          constraints: const BoxConstraints(minHeight: 172),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppDesignTokens.radiusMd),
            border: Border.all(
              width: _focused ? 1.5 : 0,
              color: _focused ? AppTheme.pearlElectricBlue : Colors.transparent,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDesignTokens.radiusMd - 1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 96,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppDesignTokens.radiusSm),
                      child: _buildStorageImage(imageCandidates),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 2, 10, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        titleText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          color: _logoAccentRed,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      if (descriptionText.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          descriptionText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: const TextStyle(
                            color: AppTheme.pearlBlue700,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ],
                      const SizedBox(height: 2),
                      Text(
                        widget.coreItem.Governorate.toString().trim().isEmpty
                            ? 'المحافظة غير محددة'
                            : widget.coreItem.Governorate.toString(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      const SizedBox(height: 6),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: _logoAccentRed.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: _logoAccentRed.withValues(alpha: 0.45),
                            ),
                          ),
                          child: Text(
                            priceText,
                            textDirection: TextDirection.rtl,
                            style: const TextStyle(
                              color: _logoAccentRed,
                              fontSize: AppDesignTokens.textSm,
                              fontWeight: FontWeight.w800,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
