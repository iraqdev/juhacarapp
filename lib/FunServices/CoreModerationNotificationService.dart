import 'package:flutter/material.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

/// بعد موافقة/رفض المنشور من الإدارة: إرسال `have_noti` للسيرفر ليصل FCM للناشر ويُخزَّن في شاشة الإشعارات.
class CoreModerationNotificationService {
  static final _uuid = Uuid();

  static void sendPublisherModerationNotice(
    BuildContext context, {
    required CoreMainModel core,
    required MyUsersApp_Provider adminProvider,
    required String actionBackOffice,
    required String actionBoMessage,
  }) {
    if (actionBackOffice != 'accept' && actionBackOffice != 'reject') {
      return;
    }
    final receiver = core.UserId?.toString().trim() ?? '';
    if (receiver.isEmpty) {
      return;
    }

    final admin = adminProvider.userApp;
    final idtmp = _uuid.v4();
    final n = NotificationModel.fromMapID(idtmp, NotificationModel.staticToJsonID());
    n.Index = 0;
    n.receiver_id = receiver;
    n.sender_id = admin.id;
    n.sender_name = admin.role.toString() == 'store'
        ? (admin.StoreName ?? '')
        : (admin.NameUser ?? '');
    n.sender_image = admin.role.toString() == 'store'
        ? (admin.StoreUrlLogo != null
            ? admin.StoreUrlLogo!['filename']?.toString() ?? ''
            : '')
        : (admin.urlImageAvatar != null
            ? admin.urlImageAvatar!['filename']?.toString() ?? ''
            : '');
    n.sender_type = admin.role?.toString() ?? 'admin';

    final bo = actionBoMessage.trim();
    final title = actionBackOffice == 'accept'
        ? 'تم قبول منشورك'
        : (bo.isEmpty
            ? 'تم رفض منشورك'
            : 'تم رفض منشورك: $bo');
    n.title = title.length > 220 ? '${title.substring(0, 217)}...' : title;
    n.target_url = 'post';
    n.status = 'new';
    n.created_at = DateTime.now().toUtc();
    n.seen_at = DateTime.now().toUtc();
    n.expire_at = DateTime.now().toUtc().add(const Duration(days: 7));
    n.CoreOrAsk = core.CoreOrAsk?.toString() ?? 'core';
    n.idObject = core.id ?? '';
    n.mediaObject = '';
    n.titleObject = core.Title ?? '';
    n.ActionType = 'core_moderate';
    n.typeMedia = '';

    try {
      final socket = Provider.of<SocketService>(context, listen: false);
      socket.socket.emit('have_noti', {
        'title': n.title,
        'SenderId': n.sender_id,
        'SenderName': n.sender_name,
        'SenderImageUrl': n.sender_image,
        'ReceiverID': receiver,
        'NotiID': idtmp,
        'NotiForReceiver': n.toJsonID(),
      });
    } catch (_) {
      // تجاهل إن لم يكن السوكت متصلاً
    }
  }
}
