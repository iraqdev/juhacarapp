import 'package:cloud_firestore/cloud_firestore.dart';

class AskWorkshopComment {
  final String id;
  final String askId;
  final String authorUserId;
  final String authorName;
  /// `workshop` أو `user`
  final String authorRole;
  final String text;
  final DateTime? createdAt;

  const AskWorkshopComment({
    required this.id,
    required this.askId,
    required this.authorUserId,
    required this.authorName,
    required this.authorRole,
    required this.text,
    this.createdAt,
  });

  static AskWorkshopComment fromDoc(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final m = doc.data();
    DateTime? createdAt;
    final raw = m['createdAt'];
    if (raw is Timestamp) {
      createdAt = raw.toDate();
    } else if (raw is String && raw.isNotEmpty) {
      createdAt = DateTime.tryParse(raw);
    }
    return AskWorkshopComment(
      id: doc.id,
      askId: (m['askId'] ?? '').toString(),
      authorUserId: (m['authorUserId'] ?? '').toString(),
      authorName: (m['authorName'] ?? '').toString(),
      authorRole: (m['authorRole'] ?? '').toString(),
      text: (m['text'] ?? '').toString(),
      createdAt: createdAt,
    );
  }
}
