import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_cart_state.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class SpareOfferDetailsScreen extends StatelessWidget {
  final StoreOfferItem offer;

  const SpareOfferDetailsScreen({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          offer.displayTitle,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: ColoredBox(
              color: Colors.white,
              child: SizedBox(
                height: 220,
                width: double.infinity,
                child: offer.imageUrl.trim().isEmpty
                    ? const Center(
                        child: Icon(
                          Icons.local_offer_outlined,
                          size: 48,
                          color: AppTheme.pearlElectricBlue,
                        ),
                      )
                    : CachedNetworkImage(
                        imageUrl: offer.imageUrl,
                        fit: BoxFit.contain,
                        placeholder: (_, __) =>
                            const ColoredBox(color: Colors.white),
                        errorWidget: (_, __, ___) => const Center(
                          child: Icon(Icons.broken_image_outlined),
                        ),
                      ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                offer.price != null ? '${offer.price} د.ع' : 'بدون سعر',
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                  color: AppTheme.pearlBlue700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              offer.description.isNotEmpty ? offer.description : 'لا يوجد وصف',
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 14,
                height: 1.6,
                color: AppTheme.pearlSlate,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {
                SpareCartState.instance.addOffer(offer);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تمت إضافة العرض إلى السلة')),
                );
              },
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text(
                'شراء العرض كامل',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
