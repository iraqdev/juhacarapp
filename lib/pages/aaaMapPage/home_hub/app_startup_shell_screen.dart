import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/mainASKStage.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/app_startup_hub_screen.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/store_categories_tab_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_cart_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_cart_state.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

/// الحاوية الرئيسية بعد Splash — شريط سفلي: فئات | اسأل جحا | الرئيسية | السلة.
class AppStartupShellScreen extends StatefulWidget {
  final StartupHubTarget target;

  const AppStartupShellScreen({
    super.key,
    required this.target,
  });

  @override
  State<AppStartupShellScreen> createState() => _AppStartupShellScreenState();
}

class _AppStartupShellScreenState extends State<AppStartupShellScreen> {
  static const int _homeTabIndex = 2;

  int _currentIndex = _homeTabIndex;
  final GlobalKey<AppStartupHubScreenState> _homeKey =
      GlobalKey<AppStartupHubScreenState>();

  void _onTabSelected(int index) {
    if (index == _currentIndex && index == _homeTabIndex) {
      _homeKey.currentState?.refreshAndScrollToTop();
      return;
    }
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppTheme.pearlSnow,
        body: IndexedStack(
          index: _currentIndex,
          children: [
            const StoreCategoriesTabScreen(),
            // يُبنى تبويب اسأل فقط عند فتحه لتفادي تحميل صور بروابط فارغة وهو مخفي
            _currentIndex == 1
                ? const MainAskStageCreateAndListView()
                : const SizedBox.shrink(),
            AppStartupHubScreen(
              key: _homeKey,
              target: widget.target,
              embedded: true,
            ),
            const SpareCartScreen(),
          ],
        ),
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 12,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: AnimatedBuilder(
              animation: SpareCartState.instance,
              builder: (_, __) {
                final cartCount = SpareCartState.instance.totalItems;
                return BottomNavigationBar(
                  currentIndex: _currentIndex,
                  onTap: _onTabSelected,
                  type: BottomNavigationBarType.fixed,
                  backgroundColor: Colors.white,
                  selectedItemColor: primary,
                  unselectedItemColor:
                      AppTheme.pearlSlate.withValues(alpha: 0.55),
                  selectedLabelStyle: const TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w800,
                    fontSize: 11,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                  items: [
                    const BottomNavigationBarItem(
                      icon: Icon(Icons.category_rounded),
                      label: 'الفئات',
                    ),
                    const BottomNavigationBarItem(
                      icon: Icon(Icons.chat_bubble_outline_rounded),
                      label: 'اسأل جحا',
                    ),
                    const BottomNavigationBarItem(
                      icon: Icon(Icons.home_rounded),
                      label: 'الرئيسية',
                    ),
                    BottomNavigationBarItem(
                      icon: _CartNavIcon(count: cartCount),
                      label: 'السلة',
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _CartNavIcon extends StatelessWidget {
  final int count;

  const _CartNavIcon({required this.count});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        const Icon(Icons.shopping_cart_outlined),
        if (count > 0)
          Positioned(
            right: -6,
            top: -4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: const Color(0xFFDC2626),
                borderRadius: BorderRadius.circular(10),
              ),
              constraints: const BoxConstraints(minWidth: 16),
              child: Text(
                count > 99 ? '99+' : '$count',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
