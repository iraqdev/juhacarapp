import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:juhacar/FunServices/sendWhatsAppMessage.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_cart_state.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_store_repository.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/product_horizontal_list.dart';

class SpareProductDetailsScreen extends StatefulWidget {
  final StoreProductItem product;

  const SpareProductDetailsScreen({super.key, required this.product});

  @override
  State<SpareProductDetailsScreen> createState() =>
      _SpareProductDetailsScreenState();
}

class _SpareProductDetailsScreenState extends State<SpareProductDetailsScreen> {
  final SpareStoreRepository _repo = SpareStoreRepository();
  final SpareCartState _cart = SpareCartState.instance;
  List<StoreProductItem> _related = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadRelated();
  }

  Future<void> _loadRelated() async {
    final data = await _repo.fetchRelatedBySpec(
      category: widget.product.category,
      carType: widget.product.carType,
      carModelName: widget.product.carModelName,
      carYear: widget.product.carYear,
      excludeProductId: widget.product.id,
      limit: 50,
    );
    if (!mounted) return;
    setState(() {
      _related = data;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final images = p.imageUrls.isNotEmpty
        ? p.imageUrls.take(8).toList()
        : (p.imageUrl.isNotEmpty ? [p.imageUrl] : <String>[]);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          p.productName,
          style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 20),
        children: [
          _ImagesSection(images: images),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: _buildPriceSection(p),
          ),
          const SizedBox(height: 10),
          _InfoTile(
            title: 'وصف المنتج',
            value: p.description.isNotEmpty ? p.description : 'لا يوجد وصف',
          ),
          if (p.origin.isNotEmpty || p.warranty.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (p.origin.isNotEmpty)
                    Expanded(
                      child: _InfoTile(
                        title: 'المنشأ',
                        value: p.origin,
                      ),
                    ),
                  if (p.origin.isNotEmpty && p.warranty.isNotEmpty)
                    const SizedBox(width: 10),
                  if (p.warranty.isNotEmpty)
                    Expanded(
                      child: _InfoTile(
                        title: 'الضمان',
                        value: p.warranty,
                      ),
                    ),
                ],
              ),
            ),
          _InfoTile(
            title: 'البراند',
            value: p.brandName.isNotEmpty ? p.brandName : 'غير محدد',
          ),
          if (p.materialNumber.isNotEmpty)
            _InfoTile(
              title: 'رقم المنتج',
              value: p.materialNumber,
            ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFFF6B6B),
                          Color(0xFFFF4343),
                          Color(0xFF9B1C1C),
                        ],
                      ),
                    ),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _cart.addProduct(p);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('تمت الإضافة إلى السلة'),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      icon: const Icon(Icons.add_shopping_cart_rounded),
                      label: const Text(
                        'إضافة إلى السلة',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      try {
                        sendWhatsAppMessage(
                          kAppWhatsAppNumber,
                          p.productName,
                          p.description,
                          images.isNotEmpty ? images.first : '',
                          'image',
                        );
                      } catch (_) {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('تعذر فتح واتساب الآن'),
                            ),
                          );
                        }
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.green,
                      side: const BorderSide(color: Colors.green, width: 1.4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    icon: const Icon(Icons.chat_rounded, color: Colors.green),
                    label: const Text(
                      'واتساب',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (_loading)
            const Center(child: CircularProgressIndicator())
          else
            ProductHorizontalList(
              title: 'منتجات ذات صلة',
              products: _related.take(50).toList(),
              onTap: (item) {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => SpareProductDetailsScreen(product: item),
                ));
              },
            ),
        ],
      ),
    );
  }

  Widget _buildPriceSection(StoreProductItem p) {
    final hasOld = p.oldPrice != null &&
        p.price != null &&
        p.oldPrice != p.price;

    if (hasOld) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            '${p.oldPrice} د.ع',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
              decoration: TextDecoration.lineThrough,
              decorationThickness: 1.5,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            '${p.price} د.ع',
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 21,
              fontWeight: FontWeight.w900,
              color: Color(0xFFDC2626),
            ),
          ),
        ],
      );
    }

    if (p.price != null) {
      return Text(
        '${p.price} د.ع',
        textAlign: TextAlign.right,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 21,
          fontWeight: FontWeight.w900,
          color: Color(0xFF1E40AF),
        ),
      );
    }

    return const Text(
      'السعر غير محدد',
      textAlign: TextAlign.right,
      style: TextStyle(
        fontFamily: 'Cairo',
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Color(0xFF64748B),
      ),
    );
  }
}

class _ImagesSection extends StatefulWidget {
  final List<String> images;

  const _ImagesSection({required this.images});

  @override
  State<_ImagesSection> createState() => _ImagesSectionState();
}

class _ImagesSectionState extends State<_ImagesSection> {
  int _current = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _openFullscreenGallery(int startIndex) async {
    final result = await Navigator.of(context).push<int>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => _ProductImageGalleryScreen(
          images: widget.images,
          initialIndex: startIndex,
        ),
      ),
    );
    if (!mounted || result == null) return;
    setState(() => _current = result);
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        result,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return Container(
        height: 220,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Center(child: Icon(Icons.image_not_supported_outlined, size: 42)),
      );
    }
    return Column(
      children: [
        SizedBox(
          height: 220,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.images.length,
            onPageChanged: (i) => setState(() => _current = i),
            itemBuilder: (_, i) => GestureDetector(
              onTap: () => _openFullscreenGallery(i),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: ColoredBox(
                  color: Colors.grey.shade100,
                  child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl: widget.images[i],
                      fit: BoxFit.contain,
                      alignment: Alignment.center,
                      fadeInDuration: const Duration(milliseconds: 90),
                      placeholder: (_, __) => Container(color: Colors.grey.shade300),
                      errorWidget: (_, __, ___) => Container(
                        color: Colors.grey.shade300,
                        child: const Center(child: Icon(Icons.broken_image_outlined)),
                      ),
                    ),
                    Positioned(
                      left: 8,
                      bottom: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.zoom_in, color: Colors.white, size: 16),
                            SizedBox(width: 4),
                            Text(
                              'اضغط للتكبير',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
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
          ),
        ),
        const SizedBox(height: 8),
        Text(
          widget.images.length > 1
              ? 'الصورة ${_current + 1} من ${widget.images.length} — مرّر أو اضغط للمعاينة'
              : 'اضغط على الصورة للمعاينة والتكبير',
          textAlign: TextAlign.center,
          style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _ProductImageGalleryScreen extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const _ProductImageGalleryScreen({
    required this.images,
    required this.initialIndex,
  });

  @override
  State<_ProductImageGalleryScreen> createState() =>
      _ProductImageGalleryScreenState();
}

class _ProductImageGalleryScreenState extends State<_ProductImageGalleryScreen> {
  late final PageController _pageController;
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _close() {
    Navigator.of(context).pop(_index);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _close();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false,
          leading: IconButton(
            tooltip: 'رجوع',
            onPressed: _close,
            icon: const Icon(
              Icons.arrow_forward,
              color: Colors.white,
              size: 26,
            ),
          ),
          title: Text(
            widget.images.length > 1
                ? 'الصورة ${_index + 1} من ${widget.images.length}'
                : 'معاينة الصورة',
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
        ),
        body: PageView.builder(
          controller: _pageController,
          itemCount: widget.images.length,
          onPageChanged: (i) => setState(() => _index = i),
          itemBuilder: (_, i) => InteractiveViewer(
            minScale: 0.9,
            maxScale: 4,
            child: Center(
              child: CachedNetworkImage(
                imageUrl: widget.images[i],
                fit: BoxFit.contain,
                fadeInDuration: const Duration(milliseconds: 90),
                placeholder: (_, __) => const Center(
                  child: CircularProgressIndicator(color: Colors.white54),
                ),
                errorWidget: (_, __, ___) => const Icon(
                  Icons.broken_image_outlined,
                  color: Colors.white54,
                  size: 48,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String title;
  final String value;

  const _InfoTile({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              title,
              style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
