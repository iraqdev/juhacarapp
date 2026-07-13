import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/FunServices/workshop_ask_notification_service.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/ask_workshop_comments_repository.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/models/ask_workshop_comment.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

/// تفاصيل سؤال «اسأل جحا» مع تعليقات متعددة بين صاحب الورشة وصاحب السؤال.
class WorkshopAskDetailScreen extends StatefulWidget {
  final DocumentReference<Map<String, dynamic>> askRef;
  final String askId;
  final String title;
  final String description;
  final String userName;
  final String askOwnerUserId;
  final String workshopOwnerName;
  final bool allowWorkshopReply;

  const WorkshopAskDetailScreen({
    super.key,
    required this.askRef,
    required this.askId,
    required this.title,
    required this.description,
    required this.userName,
    required this.askOwnerUserId,
    required this.workshopOwnerName,
    this.allowWorkshopReply = true,
  });

  @override
  State<WorkshopAskDetailScreen> createState() =>
      _WorkshopAskDetailScreenState();
}

class _WorkshopAskDetailScreenState extends State<WorkshopAskDetailScreen> {
  final _commentsRepo = AskWorkshopCommentsRepository();
  final _replyCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  bool _loading = true;
  bool _sending = false;
  String _title = '';
  String _description = '';
  String _userName = '';
  String? _imagePath;
  List<String> _categoryNames = [];
  List<String> _carTypeNames = [];
  String? _governorate;
  String _legacyWorkshopReply = '';
  String _legacyWorkshopReplyBy = '';
  List<AskWorkshopComment> _comments = [];

  @override
  void initState() {
    super.initState();
    _title = widget.title;
    _description = widget.description;
    _userName = widget.userName;
    _loadAll();
  }

  @override
  void dispose() {
    _replyCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  bool _canReplyAs(String userId) {
    if (userId.isEmpty) return false;
    if (userId == widget.askOwnerUserId.trim()) return true;
    return widget.allowWorkshopReply;
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    try {
      final snap = await widget.askRef.get();
      final comments = await _commentsRepo.fetchComments(widget.askId);
      if (!snap.exists) {
        if (mounted) {
          setState(() {
            _comments = comments;
            _loading = false;
          });
        }
        return;
      }
      final m = snap.data() ?? {};
      final media = m['ListMedia'];
      String? imagePath;
      if (media is List) {
        for (final item in media) {
          if (item is! Map) continue;
          if ((item['ViewerType'] ?? '').toString() != 'Image') continue;
          final path = item['MediaPath'];
          if (path is Map) {
            final fn = (path['filename'] ?? '').toString().trim();
            if (fn.isNotEmpty) {
              imagePath = fn;
              break;
            }
          }
        }
      }
      if (!mounted) return;
      setState(() {
        _title = (m['Title'] ?? _title).toString();
        _description = (m['Description'] ?? _description).toString();
        _userName = (m['UserName'] ?? _userName).toString();
        _imagePath = imagePath;
        _categoryNames = _stringListFrom(m['StoreCategoryNames']);
        _carTypeNames = _stringListFrom(m['StoreCarTypeNames']);
        final gov = (m['Governorate'] ?? '').toString().trim();
        _governorate = gov.isNotEmpty ? gov : null;
        _legacyWorkshopReply =
            (m['ActionBOMessage'] ?? '').toString().trim();
        _legacyWorkshopReplyBy =
            (m['WorkshopReplyBy'] ?? '').toString().trim();
        _comments = comments;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  List<String> _stringListFrom(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .map((e) => e.toString().trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  List<_ThreadItem> get _threadItems {
    final out = <_ThreadItem>[];
    final hasLegacyInComments = _comments.any(
      (c) =>
          c.authorRole == 'workshop' &&
          c.text.trim() == _legacyWorkshopReply.trim() &&
          _legacyWorkshopReply.isNotEmpty,
    );
    if (_legacyWorkshopReply.isNotEmpty && !hasLegacyInComments) {
      out.add(
        _ThreadItem(
          authorName: _legacyWorkshopReplyBy.isEmpty
              ? widget.workshopOwnerName
              : _legacyWorkshopReplyBy,
          authorRole: 'workshop',
          text: _legacyWorkshopReply,
          createdAt: null,
        ),
      );
    }
    for (final c in _comments) {
      out.add(
        _ThreadItem(
          authorName: c.authorName,
          authorRole: c.authorRole,
          text: c.text,
          createdAt: c.createdAt,
        ),
      );
    }
    return out;
  }

  Future<void> _submitReply() async {
    final reply = _replyCtrl.text.trim();
    if (reply.isEmpty || _sending) return;
    if (RegExp(r'\d{6,}').hasMatch(reply)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ممنوع كتابة رقم أطول من 5 أرقام داخل الرد'),
        ),
      );
      return;
    }

    final auth = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final userId = auth.userApp.id.toString().trim();
    final askOwner = widget.askOwnerUserId.trim();
    if (userId.isEmpty) return;

    final isAskOwner = userId == askOwner;
    if (!_canReplyAs(userId)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لا يمكنك الرد على هذا السؤال')),
      );
      return;
    }

    final authorRole = isAskOwner ? 'user' : 'workshop';
    final authorName = isAskOwner
        ? (auth.userApp.NameUser ?? _userName).toString()
        : (auth.userApp.role.toString() == 'store'
            ? (auth.userApp.StoreName ?? widget.workshopOwnerName).toString()
            : widget.workshopOwnerName);

    setState(() => _sending = true);
    try {
      await _commentsRepo.addComment(
        askId: widget.askId,
        askRef: widget.askRef,
        authorUserId: userId,
        authorName: authorName,
        authorRole: authorRole,
        text: reply,
      );

      final senderImage =
          (auth.userApp.urlImageAvatar?['filename'] ?? '').toString();
      if (isAskOwner) {
        await WorkshopAskNotificationService.notifyWorkshopsOnUserAskReply(
          context,
          askId: widget.askId,
          askTitle: _title,
          askDocRef: widget.askRef,
          userId: userId,
          userName: authorName,
          userImage: senderImage,
          replyPreview: reply,
        );
      } else {
        WorkshopAskNotificationService.notifyQuestionOwnerOfWorkshopReply(
          context,
          askOwnerUserId: askOwner,
          askId: widget.askId,
          askTitle: _title,
          workshopOwnerId: userId,
          workshopOwnerName: authorName,
          workshopOwnerImage: senderImage,
          workshopOwnerRole: auth.userApp.role.toString(),
          replyPreview: reply,
        );
      }

      _replyCtrl.clear();
      await _loadAll();
      if (!mounted) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollCtrl.hasClients) {
          _scrollCtrl.animateTo(
            _scrollCtrl.position.maxScrollExtent,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
          );
        }
      });
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر إرسال الرد')),
        );
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final userId = auth.userApp.id.toString().trim();
    final canReply = _canReplyAs(userId);
    final thread = _threadItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'تفاصيل السؤال',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    controller: _scrollCtrl,
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor:
                                Colors.indigo.withValues(alpha: 0.12),
                            child: const Icon(Icons.person_outline,
                                color: Colors.indigo),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _userName.isEmpty ? 'مستخدم' : _userName,
                                  style: const TextStyle(
                                    fontFamily: 'Cairo',
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                  ),
                                ),
                                const Text(
                                  'سؤال في اسأل جحا',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (_imagePath != null && _imagePath!.isNotEmpty) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            firebaseUploadPublicUrl(_imagePath!),
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const SizedBox.shrink(),
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],
                      Text(
                        _title,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                      if (_description.trim().isNotEmpty &&
                          _description.trim() != _title.trim()) ...[
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Text(
                            _description,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                      if (_governorate != null) ...[
                        const SizedBox(height: 12),
                        _chipRow('المحافظة', [_governorate!]),
                      ],
                      if (_categoryNames.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        _chipRow('الفئات', _categoryNames),
                      ],
                      if (_carTypeNames.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        _chipRow('أنواع السيارات', _carTypeNames),
                      ],
                      const SizedBox(height: 20),
                      const Text(
                        'التعليقات',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (thread.isEmpty)
                        const Text(
                          'لا توجد ردود بعد. ابدأ المحادثة.',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: Colors.black54,
                          ),
                        )
                      else
                        ...thread.map(_buildCommentBubble),
                    ],
                  ),
                ),
                if (canReply)
                  SafeArea(
                    top: false,
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border(
                          top: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _replyCtrl,
                              minLines: 1,
                              maxLines: 4,
                              textDirection: TextDirection.rtl,
                              decoration: const InputDecoration(
                                hintText: 'اكتب ردك...',
                                hintStyle: TextStyle(fontFamily: 'Cairo'),
                                border: OutlineInputBorder(),
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                              ),
                              style: const TextStyle(fontFamily: 'Cairo'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: _sending ? null : _submitReply,
                            icon: _sending
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.send_rounded,
                                    color: Colors.indigo),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _buildCommentBubble(_ThreadItem item) {
    final isWorkshop = item.authorRole == 'workshop';
    return Align(
      alignment:
          isWorkshop ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.82,
        ),
        decoration: BoxDecoration(
          color: isWorkshop
              ? Colors.indigo.withValues(alpha: 0.08)
              : Colors.green.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isWorkshop
                ? Colors.indigo.withValues(alpha: 0.25)
                : Colors.green.withValues(alpha: 0.25),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${item.authorName} · ${isWorkshop ? 'ورشة' : 'صاحب السؤال'}',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w800,
                fontSize: 12,
                color: isWorkshop ? Colors.indigo : Colors.green.shade800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.text,
              textAlign: TextAlign.right,
              style: const TextStyle(fontFamily: 'Cairo', height: 1.45),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chipRow(String label, List<String> values) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: values
              .map(
                (v) => Chip(
                  label: Text(
                    v,
                    style: const TextStyle(fontFamily: 'Cairo', fontSize: 12),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _ThreadItem {
  final String authorName;
  final String authorRole;
  final String text;
  final DateTime? createdAt;

  const _ThreadItem({
    required this.authorName,
    required this.authorRole,
    required this.text,
    this.createdAt,
  });
}
