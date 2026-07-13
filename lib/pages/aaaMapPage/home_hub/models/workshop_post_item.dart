import 'package:cloud_firestore/cloud_firestore.dart';

class WorkshopPostItem {
  final String id;
  final String workshopId;
  final String workshopName;
  final String workshopOwnerId;
  final String workshopOwnerName;
  final String workshopImagePath;
  final String description;
  final String postImagePath;
  final DateTime? createdAt;

  const WorkshopPostItem({
    required this.id,
    required this.workshopId,
    required this.workshopName,
    required this.workshopOwnerId,
    required this.workshopOwnerName,
    required this.workshopImagePath,
    required this.description,
    required this.postImagePath,
    this.createdAt,
  });

  factory WorkshopPostItem.fromDoc(
      QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final m = doc.data();
    DateTime? created;
    final raw = m['DateCreated'];
    if (raw is Timestamp) {
      created = raw.toDate();
    } else if (raw is String) {
      created = DateTime.tryParse(raw);
    }
    return WorkshopPostItem(
      id: doc.id,
      workshopId: (m['WorkshopId'] ?? '').toString(),
      workshopName: (m['WorkshopName'] ?? '').toString(),
      workshopOwnerId: (m['WorkshopOwnerId'] ?? '').toString(),
      workshopOwnerName: (m['WorkshopOwnerName'] ?? '').toString(),
      workshopImagePath: (m['WorkshopImagePath'] ?? '').toString(),
      description: (m['Description'] ?? '').toString(),
      postImagePath: (m['PostImagePath'] ?? '').toString(),
      createdAt: created,
    );
  }
}
