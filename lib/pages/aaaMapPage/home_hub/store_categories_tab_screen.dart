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
                          childAspectRatio: 0.82,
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
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            Expanded(
              child: Ink(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.pearlOutline),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: item.imageUrl != null && item.imageUrl!.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: item.imageUrl!,
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                          width: double.infinity,
                          height: double.infinity,
                          memCacheWidth: 520,
                          memCacheHeight: 520,
                          fadeInDuration: const Duration(milliseconds: 90),
                          placeholder: (_, __) => Container(
                            color: Colors.white,
                          ),
                          errorWidget: (_, __, ___) => Container(
                            color: Colors.white,
                            child: Icon(
                              icon,
                              color: AppTheme.pearlElectricBlue,
                              size: 36,
                            ),
                          ),
                        )
                      : Container(
                          color: Colors.white,
                          child: Icon(
                            icon,
                            color: AppTheme.pearlElectricBlue,
                            size: 36,
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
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
          ],
        ),
      ),
    );
  }
}
