import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_parts_browse_sequence_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_store_repository.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

/// تبويب الفئات في الشريط السفلي — يعرض فئات المنتجات من Firestore.
class StoreCategoriesTabScreen extends StatefulWidget {
  const StoreCategoriesTabScreen({super.key});

  @override
  State<StoreCategoriesTabScreen> createState() =>
      _StoreCategoriesTabScreenState();
}

class _StoreCategoriesTabScreenState extends State<StoreCategoriesTabScreen> {
  final SpareStoreRepository _repo = SpareStoreRepository();
  List<SpareCategoryItem> _categories = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final categories = await _repo.fetchCategories();
    if (!mounted) return;
    setState(() {
      _categories = categories;
      _loading = false;
    });
  }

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
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppTheme.pearlSnow,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: AppTheme.pearlSlate,
          title: const Text(
            'الفئات',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        body: _loading
            ? const Center(
                child: CircularProgressIndicator(
                  color: AppTheme.pearlElectricBlue,
                ),
              )
            : RefreshIndicator(
                onRefresh: _load,
                color: AppTheme.pearlElectricBlue,
                child: _categories.isEmpty
                    ? ListView(
                        children: const [
                          SizedBox(height: 120),
                          Center(
                            child: Text(
                              'لا توجد فئات حالياً',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 20),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 1.05,
                        ),
                        itemCount: _categories.length,
                        itemBuilder: (context, index) {
                          final item = _categories[index];
                          return _CategoryTile(
                            item: item,
                            icon: _iconFor(item.name),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) =>
                                      SparePartsBrowseSequenceScreen(
                                    parentCategory: item,
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final SpareCategoryItem item;
  final IconData icon;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.item,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.pearlOutline),
            boxShadow: [
              BoxShadow(
                color: AppTheme.pearlShadowSoft(),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (item.imageUrl != null && item.imageUrl!.isNotEmpty)
                CachedNetworkImage(
                  imageUrl: item.imageUrl!,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  memCacheWidth: 520,
                  memCacheHeight: 520,
                  fadeInDuration: const Duration(milliseconds: 90),
                  placeholder: (_, __) => Container(
                    color: AppTheme.pearlSurfaceMuted,
                  ),
                  errorWidget: (_, __, ___) => Container(
                    color: AppTheme.pearlSurfaceMuted,
                    child: Icon(icon, color: AppTheme.pearlElectricBlue, size: 36),
                  ),
                )
              else
                Container(
                  color: AppTheme.pearlSurfaceMuted,
                  child: Icon(icon, color: AppTheme.pearlElectricBlue, size: 36),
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
                    stops: const [0.0, 0.42, 0.7, 1.0],
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 12),
                  child: Text(
                    item.name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                      color: AppTheme.pearlSlate,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
