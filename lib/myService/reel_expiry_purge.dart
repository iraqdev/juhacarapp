import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:juhacar/constants/firebase_schema.dart';
import 'package:juhacar/constants/reel_expiry.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';

/// حذف ملفات الريلز من Firebase Storage ثم حذف مستند الـ core من Firestore.
/// يُستدعى بشكل غير متزامن عند اكتشاف ريل منتهي الصلاحية في نتائج الجلب.
class ReelExpiryPurge {
  static Future<void> purgeExpiredReel(CoreMainModel core) async {
    if (!reelHasPassedTtl(core)) return;
    final id = core.id?.toString();
    if (id == null || id.isEmpty) return;

    try {
      final media = core.ListMedia ?? [];
      for (final m in media) {
        final fn = m.MediaPath?.filename?.toString();
        if (fn == null || fn.isEmpty) continue;
        for (final path in <String>['uploads/$fn', 'uploads/thumbnail$fn']) {
          try {
            await FirebaseStorage.instance.ref(path).delete();
          } catch (_) {}
        }
      }

      await FirebaseFirestore.instance
          .collection(mapCollectionName(CoreMainModel.staticNameCollection()))
          .doc(id)
          .delete();
    } catch (e, st) {
      debugPrint('ReelExpiryPurge: $e\n$st');
    }
  }
}
