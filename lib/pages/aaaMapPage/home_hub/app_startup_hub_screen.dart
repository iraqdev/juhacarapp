import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/home_shortcuts_prefs.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/startup_hub_remote_config.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/startup_hub_store_section.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/startup_shortcut_nav.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_store_repository.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/banner_slider.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

/// بعد الـ Splash: الشاشة الرئيسية — ملف شخصي، بانرات، المسارات الأربعة، ثم المتجر.
enum StartupHubTarget { authenticated, guest }

class AppStartupHubScreen extends StatefulWidget {
  final StartupHubTarget target;
  final bool embedded;

  const AppStartupHubScreen({
    super.key,
    required this.target,
    this.embedded = false,
  });

  @override
  State<AppStartupHubScreen> createState() => AppStartupHubScreenState();
}

class AppStartupHubScreenState extends State<AppStartupHubScreen> {
  final SpareStoreRepository _storeRepo = SpareStoreRepository();
  final ScrollController scrollController = ScrollController();
  final GlobalKey<StartupHubStoreSectionState> storeSectionKey =
      GlobalKey<StartupHubStoreSectionState>();

  List<String> _enabled = [];
  Map<String, StartupHubTileRemote> _remote = {};
  StartupHubCardTheme _cardTheme = StartupHubCardTheme.fallback;
  List<StoreBannerItem> _banners = [];
  bool _loadingHub = true;

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  Future<void> refreshAndScrollToTop() async {
    if (scrollController.hasClients) {
      await scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
    await Future.wait([
      _reload(),
      storeSectionKey.currentState?.reload() ?? Future<void>.value(),
    ]);
  }

  @override
  void initState() {
    super.initState();
    _reload();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _reload();
    });
  }

  Future<void> _reload() async {
    final results = await Future.wait([
      HomeShortcutsPrefs.loadEnabledIds(),
      StartupHubRemoteConfig.fetch(),
      _storeRepo.fetchBanners(),
    ]);
    if (!mounted) return;
    final bundle = results[1] as StartupHubRemoteBundle;
    setState(() {
      _enabled = results[0] as List<String>;
      _remote = bundle.tiles;
      _cardTheme = bundle.cardTheme;
      _banners = results[2] as List<StoreBannerItem>;
      _loadingHub = false;
    });
  }

  void _openProfile() {
    final route =
        widget.target == StartupHubTarget.guest ? '/skipprofile' : '/profile';
    Navigator.of(context).pushNamed(route);
  }

  void _onTileTap(String id) {
    if (id == 'ask' || id == 'spare' || id == 'workshops' || id == 'cars') {
      openStartupShortcutNav(context, id);
      return;
    }
  }

  String _titleFor(String id) {
    final r = _remote[id];
    if (r != null && r.hasTitle) return r.title.trim();
    switch (id) {
      case 'spare':
        return 'قطع الغيار';
      case 'workshops':
        return 'الورش';
      case 'cars':
        return 'بيع وشراء السيارات';
      case 'ask':
        return 'اسأل جحا كار';
      default:
        return id;
    }
  }

  String _subtitleFor(String id) {
    final r = _remote[id];
    if (r != null && r.hasSubtitle) return r.subtitle.trim();
    switch (id) {
      case 'spare':
        return 'آلاف القطع الأصلية بأفضل الأسعار';
      case 'workshops':
        return 'تواصل مع أفضل الورش واحصل على عروض مباشرة';
      case 'cars':
        return 'اعرض سيارتك أو ابحث عن سيارة تناسبك';
      case 'ask':
        return 'اطرح سؤالك واحصل على نصيحة من المختصين';
      default:
        return '';
    }
  }

  String _ctaFor(String id) {
    switch (id) {
      case 'spare':
        return 'تصفح الآن';
      case 'workshops':
        return 'عرض الورش';
      case 'cars':
        return 'تصفح السيارات';
      case 'ask':
        return 'اطرح سؤالاً';
      default:
        return 'متابعة';
    }
  }

  IconData _iconFor(String id) {
    switch (id) {
      case 'spare':
        return Icons.settings_rounded;
      case 'workshops':
        return Icons.build_rounded;
      case 'cars':
        return Icons.directions_car_rounded;
      case 'ask':
        return Icons.chat_bubble_outline_rounded;
      default:
        return Icons.apps_rounded;
    }
  }

  List<String> get _orderedVisibleIds => HomeShortcutsPrefs.allIds
      .where((id) => _enabled.contains(id))
      .toList(growable: false);

  @override
  Widget build(BuildContext context) {
    final body = SafeArea(
      bottom: false,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: _loadingHub
            ? const Center(
                child: CircularProgressIndicator(
                  color: AppTheme.pearlElectricBlue,
                ),
              )
            : RefreshIndicator(
                onRefresh: refreshAndScrollToTop,
                color: AppTheme.pearlElectricBlue,
                child: CustomScrollView(
                  controller: scrollController,
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildTopBar(),
                            const SizedBox(height: 14),
                            if (_banners.isNotEmpty) ...[
                              BannerSlider(
                                banners: _banners,
                                height: 168,
                              ),
                              const SizedBox(height: 16),
                            ],
                            if (_orderedVisibleIds.isNotEmpty)
                              _buildPathsGrid(),
                            const SizedBox(height: 20),
                            StartupHubStoreSection(key: storeSectionKey),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );

    if (widget.embedded) {
      return ColoredBox(color: AppTheme.pearlSnow, child: body);
    }

    return Scaffold(
      backgroundColor: AppTheme.pearlSnow,
      body: body,
    );
  }

  Widget _buildTopBar() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Material(
          color: Colors.white,
          shape: const CircleBorder(),
          elevation: 1,
          shadowColor: Colors.black26,
          clipBehavior: Clip.antiAlias,
          child: IconButton(
            onPressed: _openProfile,
            icon: const Icon(
              Icons.person_outline_rounded,
              color: AppTheme.pearlSlate,
            ),
            tooltip: 'الملف الشخصي',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'مرحباً بك في جحا كار',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                  color: Theme.of(context).colorScheme.primary,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'كل ما تحتاجه لسيارتك في مكان واحد',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12.5,
                  height: 1.3,
                  color: AppTheme.pearlSlate.withValues(alpha: 0.62),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String? _tileImageUrl(String id) {
    final remote = _remote[id];
    if (remote == null) return null;
    final resolved = remote.resolvedBackgroundUrl.trim();
    if (resolved.isNotEmpty) return resolved;
    if (remote.hasBackground) {
      return firebaseUploadPublicUrl(remote.backgroundImageUrl);
    }
    return null;
  }

  Widget _buildPathsGrid() {
    final ids = _orderedVisibleIds;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 1.22,
      ),
      itemCount: ids.length,
      itemBuilder: (context, i) {
        final id = ids[i];
        return _HubGridCard(
          id: id,
          title: _titleFor(id),
          subtitle: _subtitleFor(id),
          cta: _ctaFor(id),
          icon: _iconFor(id),
          cardTheme: _cardTheme,
          imageUrl: _tileImageUrl(id),
          onTap: () => _onTileTap(id),
        );
      },
    );
  }
}

/// بطاقة مسار في شبكة 2×2 — تدرج افتراضي، أو صورة كاملة للمربع عند رفعها من الداش.
class _HubGridCard extends StatelessWidget {
  final String id;
  final String title;
  final String subtitle;
  final String cta;
  final IconData icon;
  final StartupHubCardTheme cardTheme;
  final VoidCallback onTap;
  final String? imageUrl;

  const _HubGridCard({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.cta,
    required this.icon,
    required this.cardTheme,
    required this.onTap,
    this.imageUrl,
  });

  static const List<Color> _darkGradient = [
    Color(0xFF3A1010),
    Color(0xFF1A0808),
    Color(0xFF0A0A0A),
  ];

  static const double _radius = 16;

  bool get _isDarkTile => id == 'workshops' || id == 'cars';

  bool get _hasFullImage =>
      imageUrl != null && imageUrl!.trim().isNotEmpty;

  List<BoxShadow> get _cardShadows => [
        BoxShadow(
          color: (_hasFullImage
                  ? Colors.black
                  : (_isDarkTile ? Colors.black : cardTheme.shadowColor))
              .withValues(
            alpha: _hasFullImage
                ? 0.22
                : (_isDarkTile ? 0.28 : cardTheme.shadowAlpha),
          ),
          blurRadius: _hasFullImage ? 14 : 16,
          offset: Offset(0, _hasFullImage ? 7 : 8),
        ),
        if (_hasFullImage)
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
      ];

  BoxDecoration _gradientDecoration() {
    final colors = _isDarkTile
        ? _darkGradient
        : (id == 'ask' ? cardTheme.askGradient : cardTheme.defaultGradient);
    return BoxDecoration(
      borderRadius: BorderRadius.circular(_radius),
      boxShadow: _cardShadows,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
        stops: const [0.0, 0.5, 1.0],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_hasFullImage) {
      return _buildFullImageCard(context);
    }
    return _buildGradientCard(context);
  }

  Widget _buildFullImageCard(BuildContext context) {
    final radius = BorderRadius.circular(_radius);
    return Material(
      color: Colors.transparent,
      elevation: 0,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: _cardShadows,
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              child: SizedBox.expand(
                child: CachedNetworkImage(
                  imageUrl: imageUrl!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  memCacheWidth: 520,
                  memCacheHeight: 430,
                  placeholder: (_, __) => ColoredBox(
                    color: AppTheme.pearlSurfaceMuted,
                    child: const Center(
                      child: SizedBox(
                        width: 26,
                        height: 26,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  ),
                  errorWidget: (_, __, ___) => _buildGradientCardInner(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGradientCardInner() {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: _isDarkTile
              ? _darkGradient
              : (id == 'ask'
                  ? cardTheme.askGradient
                  : cardTheme.defaultGradient),
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: _buildGradientContent(),
      ),
    );
  }

  Widget _buildGradientCard(BuildContext context) {
    final radius = BorderRadius.circular(_radius);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        splashColor: Colors.white.withValues(alpha: 0.15),
        child: Ink(
          decoration: _gradientDecoration(),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: _buildGradientContent(),
          ),
        ),
      ),
    );
  }

  Widget _buildGradientContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: _HubGridIcon(icon: icon),
        ),
        const Spacer(),
        Text(
          title,
          textAlign: TextAlign.right,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w900,
            fontSize: 13,
            height: 1.15,
            color: Colors.white,
          ),
        ),
        if (subtitle.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            subtitle,
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w600,
              fontSize: 10,
              height: 1.25,
              color: Colors.white.withValues(alpha: 0.88),
            ),
          ),
        ],
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerRight,
          child: _buildCtaPill(),
        ),
      ],
    );
  }

  Widget _buildCtaPill() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.38),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 10,
            color: Colors.white.withValues(alpha: 0.95),
          ),
          const SizedBox(width: 3),
          Text(
            cta,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w800,
              fontSize: 10,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _HubGridIcon extends StatelessWidget {
  final IconData icon;

  const _HubGridIcon({
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.2),
        border: Border.all(color: Colors.white.withValues(alpha: 0.45)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }
}
