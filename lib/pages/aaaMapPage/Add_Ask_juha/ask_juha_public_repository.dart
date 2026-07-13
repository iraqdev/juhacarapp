import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/ask_workshop_comments_repository.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/models/ask_workshop_comment.dart';

class PublicAskItem {
  final String id;
  final String title;
  final String description;
  final String userName;
  final String? imagePath;
  final DateTime sortDate;
  final List<AskWorkshopComment> comments;
  final String legacyWorkshopReply;
  final String legacyWorkshopReplyBy;

  const PublicAskItem({
    required this.id,
    required this.title,
    required this.description,
    required this.userName,
    this.imagePath,
    required this.sortDate,
    this.comments = const [],
    this.legacyWorkshopReply = '',
    this.legacyWorkshopReplyBy = '',
  });
}

class AskJuhaPublicRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  DateTime _parseDate(Map<String, dynamic> m) {
    for (final key in [
      'AskLastActivityAt',
      'DateUpdate',
      'DateCreated',
      'createdAt',
    ]) {
      final raw = m[key];
      if (raw is Timestamp) return raw.toDate();
      if (raw is String && raw.isNotEmpty) {
        final dt = DateTime.tryParse(raw);
        if (dt != null) return dt;
      }
    }
    return DateTime.fromMillisecondsSinceEpoch(0);
  }

  String? _extractImagePath(Map<String, dynamic> m) {
    final media = m['ListMedia'];
    if (media is! List) return null;
    for (final item in media) {
      if (item is! Map) continue;
      if ((item['ViewerType'] ?? '').toString() != 'Image') continue;
      final path = item['MediaPath'];
      if (path is Map) {
        final fn = (path['filename'] ?? '').toString().trim();
        if (fn.isNotEmpty) return fn;
      }
    }
    return null;
  }

  Future<List<PublicAskItem>> fetchAllPublicAsks({int limit = 200}) async {
    final snaps = await Future.wait([
      _db
          .collection('core_items')
          .where('CoreOrAsk', isEqualTo: 'ask')
          .limit(limit)
          .get(),
      _db
          .collection(CoreMainModel.staticNameCollection())
          .where('CoreOrAsk', isEqualTo: 'ask')
          .limit(limit)
          .get(),
    ]);

    final byId = <String, Map<String, dynamic>>{};
    for (final snap in snaps) {
      for (final d in snap.docs) {
        byId[d.id] = d.data();
      }
    }

    final commentsSnap = await _db
        .collection(AskWorkshopCommentsRepository.collection)
        .limit(1500)
        .get();
    final commentsByAsk = <String, List<AskWorkshopComment>>{};
    for (final d in commentsSnap.docs) {
      final c = AskWorkshopComment.fromDoc(d);
      if (c.askId.isEmpty) continue;
      commentsByAsk.putIfAbsent(c.askId, () => []).add(c);
    }
    for (final list in commentsByAsk.values) {
      list.sort((a, b) {
        final ad = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bd = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return ad.compareTo(bd);
      });
    }

    final out = <PublicAskItem>[];
    for (final entry in byId.entries) {
      final m = entry.value;
      final action =
          (m['ActionBackOffice'] ?? '').toString().trim().toLowerCase();
      if (action == 'reject') continue;
      final title = (m['Title'] ?? '').toString().trim();
      if (title.isEmpty) continue;

      out.add(
        PublicAskItem(
          id: entry.key,
          title: title,
          description: (m['Description'] ?? '').toString(),
          userName: (m['UserName'] ?? '').toString(),
          imagePath: _extractImagePath(m),
          sortDate: _parseDate(m),
          comments: commentsByAsk[entry.key] ?? const [],
          legacyWorkshopReply: (m['ActionBOMessage'] ?? '').toString().trim(),
          legacyWorkshopReplyBy: (m['WorkshopReplyBy'] ?? '').toString().trim(),
        ),
      );
    }

    out.sort((a, b) => b.sortDate.compareTo(a.sortDate));
    return out;
  }
}
