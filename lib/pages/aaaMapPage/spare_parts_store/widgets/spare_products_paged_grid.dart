import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/spare_store_product_card.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

/// شبكة منتجات تعرض دفعة أولى ثم المزيد عند الاقتراب من نهاية التمرير.
class SpareProductsPagedGrid extends StatefulWidget {
  static const int defaultPageSize = 24;

  final List<StoreProductItem> products;
  final ValueChanged<StoreProductItem> onTap;
  final bool showDiscountPrices;
  final int pageSize;
  final EdgeInsetsGeometry padding;
  final String emptyMessage;

  const SpareProductsPagedGrid({
    super.key,
    required this.products,
    required this.onTap,
    this.showDiscountPrices = false,
    this.pageSize = defaultPageSize,
    this.padding = const EdgeInsets.fromLTRB(14, 12, 14, 24),
    this.emptyMessage = 'لا توجد منتجات حالياً',
  });

  @override
  State<SpareProductsPagedGrid> createState() => _SpareProductsPagedGridState();
}

class _SpareProductsPagedGridState extends State<SpareProductsPagedGrid> {
  late int _visibleCount;
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _visibleCount = _initialVisible(widget.products.length);
    _controller.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(covariant SpareProductsPagedGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.products.length != widget.products.length ||
        oldWidget.pageSize != widget.pageSize) {
      // عند وصول منتجات جديدة من التحميل التدريجي: أظهر دفعة إن كانت القائمة فارغة ظاهرياً.
      if (_visibleCount == 0 && widget.products.isNotEmpty) {
        _visibleCount = _initialVisible(widget.products.length);
      } else if (_visibleCount > widget.products.length) {
        _visibleCount = widget.products.length;
      }
    }
  }

  int _initialVisible(int total) {
    if (total <= 0) return 0;
    return total < widget.pageSize ? total : widget.pageSize;
  }

  bool get _hasMore => _visibleCount < widget.products.length;

  void _onScroll() {
    if (!_hasMore || !_controller.hasClients) return;
    final pos = _controller.position;
    if (pos.pixels >= pos.maxScrollExtent - 520) {
      _loadMore();
    }
  }

  void _loadMore() {
    if (!_hasMore) return;
    setState(() {
      _visibleCount = (_visibleCount + widget.pageSize)
          .clamp(0, widget.products.length)
          .toInt();
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.products.isEmpty) {
      return Center(
        child: Text(
          widget.emptyMessage,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Cairo',
            color: AppTheme.pearlSlate,
          ),
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            controller: _controller,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: widget.padding,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: SpareStoreProductCard.listItemHeight,
            ),
            itemCount: _visibleCount,
            itemBuilder: (_, i) {
              final p = widget.products[i];
              return SpareStoreProductCard(
                item: p,
                showDiscountPrices: widget.showDiscountPrices,
                onTap: () => widget.onTap(p),
              );
            },
          ),
        ),
        if (_hasMore)
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
              child: Text(
                'تم عرض $_visibleCount من ${widget.products.length} — تابع التمرير للمزيد',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12,
                  color: AppTheme.pearlSlate.withValues(alpha: 0.65),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
