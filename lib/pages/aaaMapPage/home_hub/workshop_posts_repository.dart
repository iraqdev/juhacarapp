import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/models/workshop_post_item.dart';

class WorkshopPostsRepository {
  static const String collection = 'workshop_posts';
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<WorkshopPostItem>> fetchPosts({int limit = 200}) async {
    try {
      final snap = await _db
          .collection(collection)
          .orderBy('DateCreated', descending: true)
          .limit(limit)
          .get();
      return snap.docs.map(WorkshopPostItem.fromDoc).toList();
    } catch (_) {
      try {
        final snap = await _db.collection(collection).limit(limit).get();
        final items = snap.docs.map(WorkshopPostItem.fromDoc).toList();
        items.sort((a, b) {
          final ad = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
          final bd = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
          return bd.compareTo(ad);
        });
        return items;
      } catch (_) {
        return const [];
      }
    }
  }

  Future<String> createPost({
    required String workshopId,
    required String workshopName,
    required String workshopOwnerId,
    required String workshopOwnerName,
    required String workshopImagePath,
    required String description,
    required String postImagePath,
  }) async {
    final now = DateTime.now().toUtc();
    final ref = await _db.collection(collection).add({
      'WorkshopId': workshopId,
      'WorkshopName': workshopName,
      'WorkshopOwnerId': workshopOwnerId,
      'WorkshopOwnerName': workshopOwnerName,
      'WorkshopImagePath': workshopImagePath,
      'Description': description,
      'PostImagePath': postImagePath,
      'DateCreated': now.toIso8601String(),
      'DateUpdate': now.toIso8601String(),
    });
    return ref.id;
  }

  Future<void> updatePost({
    required String postId,
    required String description,
    required String postImagePath,
  }) async {
    await _db.collection(collection).doc(postId).update({
      'Description': description,
      'PostImagePath': postImagePath,
      'DateUpdate': DateTime.now().toUtc().toIso8601String(),
    });
  }

  Future<void> deletePost(String postId) async {
    await _db.collection(collection).doc(postId).delete();
  }
}
