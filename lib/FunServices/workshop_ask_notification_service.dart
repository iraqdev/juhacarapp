import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/store_category_car_match.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/workshop_ask_detail_screen.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

/// إشعارات أسئل «اسأل جحا» للورش المطابقة وردود الورش على المستخدمين.
class WorkshopAskNotificationService {
  static final _uuid = Uuid();
  static final _db = FirebaseFirestore.instance;

  static bool _isAcceptedWorkshop(Map<String, dynamic> m) {
    final action =
        (m['ActionBackOffice'] ?? '').toString().trim().toLowerCase();
    final statusShow =
        (m['Status_Show'] ?? '').toString().trim().toLowerCase();
    return action == 'accept' || statusShow == 'online';
  }

  static Future<List<Map<String, dynamic>>> _loadApprovedWorkshops() async {
    final results = await Future.wait([
      _db
          .collection('core_items')
          .where('Operation', isEqualTo: 'workshop_flow')
          .limit(400)
          .get(),
      _db
          .collection(CoreMainModel.staticNameCollection())
          .where('Operation', isEqualTo: 'workshop_flow')
          .limit(400)
          .get(),
    ]);
    final workshops = <String, Map<String, dynamic>>{};
    for (final snap in results) {
      for (final d in snap.docs) {
        final m = d.data();
        if ((m['CoreOrAsk'] ?? 'core').toString().toLowerCase() == 'ask') {
          continue;
        }
        if (!_isAcceptedWorkshop(m)) continue;
        workshops[d.id] = m;
      }
    }
    return workshops.values.toList();
  }

  static void _emitHaveNoti(
    BuildContext context, {
    required NotificationModel notification,
    required String receiverId,
  }) {
    if (receiverId.trim().isEmpty) return;
    try {
      final socket = Provider.of<SocketService>(context, listen: false);
      socket.socket.emit('have_noti', {
        'title': notification.title,
        'SenderId': notification.sender_id,
        'SenderName': notification.sender_name,
        'SenderImageUrl': notification.sender_image,
        'ReceiverID': receiverId,
        'NotiID': notification.id,
        'NotiForReceiver': notification.toJsonID(),
      });
    } catch (_) {}
  }

  /// يُرسل إشعاراً فقط للورش التي تطابق فئة السؤال ونوع السيارة.
  static Future<void> notifyMatchingWorkshopsOnNewAsk(
    BuildContext context, {
    required Map<String, dynamic> askDoc,
    required String askId,
    required String senderId,
    required String senderName,
    required String senderImageFilename,
    required String senderRole,
  }) async {
    final workshops = await _loadApprovedWorkshops();
    final notifiedOwners = <String>{};
    final askTitle = (askDoc['Title'] ?? 'سؤال جديد').toString();

    for (final workshop in workshops) {
      if (!StoreCategoryCarMatch.askMatchesWorkshop(askDoc, workshop)) {
        continue;
      }
      final ownerId = (workshop['UserId'] ?? '').toString().trim();
      if (ownerId.isEmpty || ownerId == senderId || notifiedOwners.contains(ownerId)) {
        continue;
      }
      notifiedOwners.add(ownerId);

      final idtmp = _uuid.v4();
      final n = NotificationModel.fromMapID(idtmp, NotificationModel.staticToJsonID());
      n.Index = 0;
      n.receiver_id = ownerId;
      n.sender_id = senderId;
      n.sender_name = senderName;
      n.sender_image = senderImageFilename;
      n.sender_type = senderRole;
      n.title = 'سؤال جديد يطابق تخصص ورشتك: $askTitle';
      if (n.title!.length > 220) {
        n.title = '${n.title!.substring(0, 217)}...';
      }
      n.target_url = 'askjuha';
      n.status = 'new';
      n.created_at = DateTime.now().toUtc();
      n.seen_at = DateTime.now().toUtc();
      n.expire_at = DateTime.now().toUtc().add(const Duration(days: 3));
      n.CoreOrAsk = 'ask';
      n.idObject = askId;
      n.mediaObject = '';
      n.titleObject = askTitle;
      n.ActionType = 'ask';
      n.typeMedia = '';

      _emitHaveNoti(context, notification: n, receiverId: ownerId);
    }
  }

  /// إشعار صاحب السؤال عند رد الورشة.
  static void notifyQuestionOwnerOfWorkshopReply(
    BuildContext context, {
    required String askOwnerUserId,
    required String askId,
    required String askTitle,
    required String workshopOwnerId,
    required String workshopOwnerName,
    required String workshopOwnerImage,
    required String workshopOwnerRole,
    required String replyPreview,
  }) {
    final owner = askOwnerUserId.trim();
    if (owner.isEmpty || owner == workshopOwnerId) return;

    final preview = replyPreview.trim();
    final body = preview.isEmpty
        ? 'وصلك رد من $workshopOwnerName على سؤالك'
        : 'رد $workshopOwnerName: ${preview.length > 80 ? '${preview.substring(0, 77)}...' : preview}';

    final idtmp = _uuid.v4();
    final n = NotificationModel.fromMapID(idtmp, NotificationModel.staticToJsonID());
    n.Index = 0;
    n.receiver_id = owner;
    n.sender_id = workshopOwnerId;
    n.sender_name = workshopOwnerName;
    n.sender_image = workshopOwnerImage;
    n.sender_type = workshopOwnerRole;
    n.title = body;
    n.target_url = 'askjuha';
    n.status = 'new';
    n.created_at = DateTime.now().toUtc();
    n.seen_at = DateTime.now().toUtc();
    n.expire_at = DateTime.now().toUtc().add(const Duration(days: 7));
    n.CoreOrAsk = 'ask';
    n.idObject = askId;
    n.mediaObject = '';
    n.titleObject = askTitle;
    n.ActionType = 'ask';
    n.typeMedia = '';

    _emitHaveNoti(context, notification: n, receiverId: owner);
  }

  /// إشعار الورش المطابقة عند رد صاحب السؤال.
  static Future<void> notifyWorkshopsOnUserAskReply(
    BuildContext context, {
    required String askId,
    required String askTitle,
    required DocumentReference<Map<String, dynamic>> askDocRef,
    required String userId,
    required String userName,
    required String userImage,
    required String replyPreview,
  }) async {
    final askSnap = await askDocRef.get();
    if (!askSnap.exists) return;
    final askDoc = askSnap.data() ?? {};
    final workshops = await _loadApprovedWorkshops();
    final notifiedOwners = <String>{};
    final preview = replyPreview.trim();
    final body = preview.length > 120 ? '${preview.substring(0, 117)}...' : preview;

    for (final workshop in workshops) {
      if (!StoreCategoryCarMatch.askMatchesWorkshop(askDoc, workshop)) {
        continue;
      }
      final ownerId = (workshop['UserId'] ?? '').toString().trim();
      if (ownerId.isEmpty || ownerId == userId || notifiedOwners.contains(ownerId)) {
        continue;
      }
      notifiedOwners.add(ownerId);

      final idtmp = _uuid.v4();
      final n = NotificationModel.fromMapID(idtmp, NotificationModel.staticToJsonID());
      n.Index = 0;
      n.receiver_id = ownerId;
      n.sender_id = userId;
      n.sender_name = userName;
      n.sender_image = userImage;
      n.sender_type = 'user';
      n.title = 'رد جديد من صاحب السؤال على: $askTitle';
      if (n.title!.length > 220) {
        n.title = '${n.title!.substring(0, 217)}...';
      }
      n.target_url = 'askjuha';
      n.status = 'new';
      n.created_at = DateTime.now().toUtc();
      n.seen_at = DateTime.now().toUtc();
      n.expire_at = DateTime.now().toUtc().add(const Duration(days: 7));
      n.CoreOrAsk = 'ask';
      n.idObject = askId;
      n.mediaObject = body;
      n.titleObject = askTitle;
      n.ActionType = 'ask';
      n.typeMedia = '';

      _emitHaveNoti(context, notification: n, receiverId: ownerId);
    }
  }

  /// يفتح شاشة التعليقات لصاحب السؤال.
  static Future<bool> tryOpenAskThreadForQuestionOwner(
    BuildContext context,
    String askId,
  ) async {
    final id = askId.trim();
    if (id.isEmpty) return false;

    final auth = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final userId = auth.userApp.id.toString().trim();
    if (userId.isEmpty) return false;

    DocumentReference<Map<String, dynamic>>? askRef;
    Map<String, dynamic>? askData;
    for (final col in ['core_items', CoreMainModel.staticNameCollection()]) {
      final ref = _db.collection(col).doc(id);
      final snap = await ref.get();
      if (!snap.exists) continue;
      askRef = ref;
      askData = snap.data();
      break;
    }
    if (askRef == null || askData == null) return false;
    final askOwner = (askData['UserId'] ?? '').toString().trim();
    if (askOwner != userId) return false;
    if ((askData['CoreOrAsk'] ?? '').toString().toLowerCase() != 'ask') {
      return false;
    }

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => WorkshopAskDetailScreen(
          askRef: askRef!,
          askId: id,
          title: (askData!['Title'] ?? '').toString(),
          description: (askData['Description'] ?? '').toString(),
          userName: (askData['UserName'] ?? auth.userApp.NameUser ?? '').toString(),
          askOwnerUserId: askOwner,
          workshopOwnerName: 'الورشة',
          allowWorkshopReply: false,
        ),
      ),
    );
    return true;
  }

  /// يفتح شاشة تفاصيل السؤال لصاحب الورشة المطابقة (بدل شاشة المحادثة القديمة).
  static Future<bool> tryOpenWorkshopAskForOwner(
    BuildContext context,
    String askId,
  ) async {
    final id = askId.trim();
    if (id.isEmpty) return false;

    final auth = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final userId = auth.userApp.id.toString().trim();
    final storeId = auth.userApp.StoreID.toString().trim();
    if (userId.isEmpty) return false;

    final workshops = await _loadApprovedWorkshops();
    Map<String, dynamic>? myWorkshop;
    for (final m in workshops) {
      final ownerUser = (m['UserId'] ?? '').toString().trim();
      final ownerStore = (m['StoreId'] ?? '').toString().trim();
      if (ownerUser == userId || (storeId.isNotEmpty && ownerStore == storeId)) {
        myWorkshop = m;
        break;
      }
    }
    if (myWorkshop == null) return false;

    DocumentReference<Map<String, dynamic>>? askRef;
    Map<String, dynamic>? askData;
    for (final col in ['core_items', CoreMainModel.staticNameCollection()]) {
      final ref = _db.collection(col).doc(id);
      final snap = await ref.get();
      if (!snap.exists) continue;
      askRef = ref;
      askData = snap.data();
      break;
    }
    if (askRef == null || askData == null) return false;
    final askRefDoc = askRef;
    final askDoc = askData;
    if ((askDoc['CoreOrAsk'] ?? '').toString().toLowerCase() != 'ask') {
      return false;
    }
    if (!StoreCategoryCarMatch.askMatchesWorkshop(askDoc, myWorkshop)) {
      return false;
    }

    final workshop = myWorkshop;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => WorkshopAskDetailScreen(
          askRef: askRefDoc,
          askId: id,
          title: (askDoc['Title'] ?? '').toString(),
          description: (askDoc['Description'] ?? '').toString(),
          userName: (askDoc['UserName'] ?? '').toString(),
          askOwnerUserId: (askDoc['UserId'] ?? '').toString(),
          workshopOwnerName: (workshop['StoreName'] ??
                  workshop['UserName'] ??
                  auth.userApp.NameUser ??
                  '')
              .toString(),
          allowWorkshopReply: true,
        ),
      ),
    );
    return true;
  }
}
