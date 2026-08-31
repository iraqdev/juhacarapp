import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_offer_details_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/widgets/spare_store_offer_card.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class SpareSliderOffersScreen extends StatelessWidget {
  final List<StoreOfferItem> offers;

  const SpareSliderOffersScreen({
    super.key,
    required this.offers,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'عروض',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
        ),
      ),
      body: offers.isEmpty
          ? const Center(
              child: Text(
                'لا توجد عروض حالياً',
                style: TextStyle(fontFamily: 'Cairo', color: AppTheme.pearlSlate),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
              itemCount: offers.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                final o = offers[i];
                return SpareStoreOfferCard(
                  item: o,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SpareOfferDetailsScreen(offer: o),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
