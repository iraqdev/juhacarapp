import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/models/ask_workshop_comment.dart';

class AskWorkshopCommentsRepository {
  static const String collection = 'ask_workshop_comments';
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<AskWorkshopComment>> fetchComments(String askId) async {
    final id = askId.trim();
    if (id.isEmpty) return const [];
    try {
      final snap = await _db
          .collection(collection)
          .where('askId', isEqualTo: id)
          .orderBy('createdAt', descending: false)
          .limit(200)
          .get();
      return snap.docs.map(AskWorkshopComment.fromDoc).toList();
    } catch (_) {
      final snap = await _db
          .collection(collection)
          .where('askId', isEqualTo: id)
          .limit(200)
          .get();
      final items = snap.docs.map(AskWorkshopComment.fromDoc).toList();
      items.sort((a, b) {
        final ad = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bd = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return ad.compareTo(bd);
      });
      return items;
    }
  }

  Future<int> countComments(String askId) async {
    final items = await fetchComments(askId);
    return items.length;
  }

  Future<void> addComment({
    required String askId,
    required DocumentReference<Map<String, dynamic>> askRef,
    required String authorUserId,
    required String authorName,
    required String authorRole,
    required String text,
  }) async {
    final now = DateTime.now().toUtc();
    await _db.collection(collection).add({
      'askId': askId,
      'authorUserId': authorUserId,
      'authorName': authorName,
      'authorRole': authorRole,
      'text': text,
      'createdAt': now.toIso8601String(),
    });
    await askRef.update({
      'DateUpdate': now.toIso8601String(),
      'AskLastActivityAt': now.toIso8601String(),
    });
  }
}
