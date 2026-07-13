import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/mainASKStage.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/cars_trade_hub_screen.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/workshops_hub_screen.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/spare_parts_store_screen.dart';

/// يفتح الشاشة المرتبطة بمعرّف الاختصار بعد الوصول للرئيسية.
void openStartupShortcutNav(BuildContext context, String id) {
  switch (id) {
    case 'spare':
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const SparePartsStoreScreen(),
        ),
      );
      break;
    case 'workshops':
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const WorkshopsHubScreen(),
        ),
      );
      break;
    case 'cars':
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const CarsTradeHubScreen(),
        ),
      );
      break;
    case 'ask':
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const MainAskStageCreateAndListView(),
        ),
      );
      break;
  }
}
