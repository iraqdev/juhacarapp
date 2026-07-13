import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:juhacar/FunServices/store_category_car_match.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/models/workshop_post_item.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/workshop_post_create_screen.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/workshop_posts_repository.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/workshop_ask_detail_screen.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/workshop_register_screen.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

/// شاشة الورش: أقسام تتعلق بالصيانة/الورش من إعدادات التطبيق، ثم فتح منشورات القسم.
class WorkshopsHubScreen extends StatefulWidget {
  const WorkshopsHubScreen({super.key});

  @override
  State<WorkshopsHubScreen> createState() => _WorkshopsHubScreenState();
}

class _WorkshopsHubScreenState extends State<WorkshopsHubScreen> {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  static _WorkshopRecord? _cachedApprovedWorkshop;
  static List<_WorkshopRecord> _cachedAllApprovedWorkshops = <_WorkshopRecord>[];
  static List<_AskRecord> _cachedAsks = <_AskRecord>[];
  static List<WorkshopPostItem> _cachedPosts = <WorkshopPostItem>[];
  static DateTime? _cachedAt;
  _WorkshopRecord? _approvedWorkshop;
  List<_WorkshopRecord> _allApprovedWorkshops = <_WorkshopRecord>[];
  List<_AskRecord> _asks = <_AskRecord>[];
  List<WorkshopPostItem> _posts = <WorkshopPostItem>[];
  final _postsRepo = WorkshopPostsRepository();
  bool _loading = true;
  final Set<String> _expandedWorkshopIds = <String>{};

  static bool _workshopLike(SettingDepartmentModel d) {
    final ar = d.DepartmentAr.toString().toLowerCase();
    final id = d.Department.toString().toLowerCase();
    return ar.contains('ورش') ||
        ar.contains('صيانة') ||
        ar.contains('خدمات') ||
        ar.contains('ورشة') ||
        id.contains('workshop') ||
        id.contains('service');
  }

  static bool _workshopLikeText(String value) {
    final t = value.toLowerCase();
    return t.contains('ورش') ||
        t.contains('ورشة') ||
        t.contains('صيانة') ||
        t.contains('خدمات') ||
        t.contains('workshop') ||
        t.contains('service');
  }

  static bool _isAcceptedWorkshop(Map<String, dynamic> m) {
    final action = (m['ActionBackOffice'] ?? '').toString().trim().toLowerCase();
    final statusShow = (m['Status_Show'] ?? '').toString().trim().toLowerCase();
    return action == 'accept' || statusShow == 'online';
  }

  @override
  void initState() {
    super.initState();
    final cacheStillFresh = _cachedAt != null &&
        DateTime.now().difference(_cachedAt!).inMinutes < 3;
    if (cacheStillFresh) {
      _approvedWorkshop = _cachedApprovedWorkshop;
      _allApprovedWorkshops = List<_WorkshopRecord>.from(_cachedAllApprovedWorkshops);
      _asks = List<_AskRecord>.from(_cachedAsks);
      _posts = List<WorkshopPostItem>.from(_cachedPosts);
      _loading = false;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData(silentRefresh: cacheStillFresh);
    });
  }

  Future<void> _loadData({bool silentRefresh = false}) async {
    final auth = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final userId = auth.userApp.id.toString().trim();
    final storeId = auth.userApp.StoreID.toString().trim();
    final loggedIn = userId.isNotEmpty;

    if (!silentRefresh) {
      setState(() {
        _loading = true;
      });
    }

    final postsFuture = _postsRepo.fetchPosts();

    final localWorkshopDepIds =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false)
            .ListSettingDepartmentModel
            .where(_workshopLike)
            .map((d) => d.Department.toString())
            .where((id) => id.trim().isNotEmpty)
            .toSet();
    final snapResults = await Future.wait([
      _db.collection('departments').get(),
      _db.collection('core_items').limit(500).get(),
      _db.collection(CoreMainModel.staticNameCollection()).limit(500).get(),
      postsFuture,
    ]);
    final depSnap = snapResults[0] as QuerySnapshot<Map<String, dynamic>>;
    final remoteWorkshopDepIds = depSnap.docs
        .where((d) {
          final m = d.data();
          final ar = (m['DepartmentAr'] ?? '').toString();
          final id = (m['Department'] ?? '').toString();
          return _workshopLikeText(ar) || _workshopLikeText(id);
        })
        .map((d) => (d.data()['Department'] ?? '').toString())
        .where((id) => id.trim().isNotEmpty)
        .toSet();
    final workshopDepIds = <String>{...localWorkshopDepIds, ...remoteWorkshopDepIds};

    final workshopDocs = <QueryDocumentSnapshot<Map<String, dynamic>>>[
      ...(snapResults[1] as QuerySnapshot<Map<String, dynamic>>).docs,
      ...(snapResults[2] as QuerySnapshot<Map<String, dynamic>>).docs,
    ];
    print('workshops_hub: total docs fetched = ${workshopDocs.length}');
    print('workshops_hub: workshopDepIds = ${workshopDepIds.length}');
    final allApproved = <_WorkshopRecord>[];
    _WorkshopRecord? myWorkshop;
    Map<String, dynamic>? myWorkshopData;
    int acceptedCount = 0;
    int passedWorkshopFilter = 0;
    for (final d in workshopDocs) {
      final m = d.data();
      if (!_isAcceptedWorkshop(m)) continue;
      acceptedCount++;
      final coreOrAsk = (m['CoreOrAsk'] ?? 'core').toString().toLowerCase();
      if (coreOrAsk == 'ask') continue;
      final depId = (m['DepartmentId'] ?? '').toString();
      final operation = (m['Operation'] ?? '').toString();
      final userOrStore = (m['UserOrStore'] ?? m['FromStoreOrUser'] ?? '').toString().toLowerCase();
      final title = (m['Title'] ?? '').toString();
      final desc = (m['Description'] ?? '').toString();
      final isWorkshop = operation == 'workshop_flow' ||
          depId == 'workshop_general' ||
          workshopDepIds.contains(depId) ||
          _workshopLikeText(depId) ||
          _workshopLikeText(title) ||
          _workshopLikeText(desc) ||
          (userOrStore == 'store');
      if (!isWorkshop) continue;
      passedWorkshopFilter++;
      allApproved.add(
        _WorkshopRecord(
          ref: d.reference,
          id: d.id,
          title: (m['Title'] ?? '').toString(),
          description: (m['Description'] ?? '').toString(),
          ownerName: (m['StoreName'] ?? m['UserName'] ?? '').toString(),
          imagePath: _extractWorkshopImagePath(m),
        ),
      );
      final ownerUser = (m['UserId'] ?? '').toString().trim();
      final ownerStore = (m['StoreId'] ?? '').toString().trim();
      final isMine = loggedIn &&
          (ownerUser == userId || (storeId.isNotEmpty && ownerStore == storeId));
      if (isMine) {
        myWorkshopData = Map<String, dynamic>.from(m);
        myWorkshop = _WorkshopRecord(
          ref: d.reference,
          id: d.id,
          title: (m['Title'] ?? '').toString(),
          description: (m['Description'] ?? '').toString(),
          ownerName: (m['StoreName'] ?? m['UserName'] ?? '').toString(),
          imagePath: _extractWorkshopImagePath(m),
          categoryIds: StoreCategoryCarMatch.idsFrom(m['StoreCategoryIds']),
          carTypeIds: StoreCategoryCarMatch.idsFrom(m['StoreCarTypeIds']),
        );
        break;
      }
    }
    print('workshops_hub: accepted docs = $acceptedCount');
    print('workshops_hub: workshop docs after filter = $passedWorkshopFilter');

    final asks = <_AskRecord>[];
    if (loggedIn && myWorkshop != null && myWorkshopData != null) {
      final askSnaps = await Future.wait([
        _db
            .collection('core_items')
            .where('CoreOrAsk', isEqualTo: 'ask')
            .limit(300)
            .get(),
        _db
            .collection(CoreMainModel.staticNameCollection())
            .where('CoreOrAsk', isEqualTo: 'ask')
            .limit(300)
            .get(),
      ]);
      final askDocs = <QueryDocumentSnapshot<Map<String, dynamic>>>[
        ...askSnaps[0].docs,
        ...askSnaps[1].docs,
      ];
      final seenAskIds = <String>{};
      for (final d in askDocs) {
        if (!seenAskIds.add(d.id)) continue;
        final m = d.data();
        final action = (m['ActionBackOffice'] ?? '').toString().trim().toLowerCase();
        if (action == 'reject') continue;
        if (!StoreCategoryCarMatch.askMatchesWorkshop(m, myWorkshopData!)) {
          continue;
        }
        asks.add(
          _AskRecord(
            ref: d.reference,
            id: d.id,
            title: (m['Title'] ?? '').toString(),
            description: (m['Description'] ?? '').toString(),
            userName: (m['UserName'] ?? '').toString(),
            ownerUserId: (m['UserId'] ?? '').toString(),
            sortDate: _parseAskSortDate(m),
          ),
        );
      }
      asks.sort((a, b) => b.sortDate.compareTo(a.sortDate));
    }

    final posts = snapResults[3] as List<WorkshopPostItem>;

    if (mounted) {
      setState(() {
        _approvedWorkshop = loggedIn ? myWorkshop : null;
        _allApprovedWorkshops = allApproved;
        _asks = asks;
        _posts = posts;
        _loading = false;
      });
      if (loggedIn) {
        _cachedApprovedWorkshop = myWorkshop;
      }
      _cachedAllApprovedWorkshops = List<_WorkshopRecord>.from(allApproved);
      _cachedAsks = List<_AskRecord>.from(asks);
      _cachedPosts = List<WorkshopPostItem>.from(posts);
      _cachedAt = DateTime.now();
    }
    print('workshops_hub: allApprovedWorkshops shown = ${allApproved.length}');
    print('workshops_hub: myWorkshop exists = ${myWorkshop != null}');
  }

  Future<void> _editWorkshop() async {
    final workshop = _approvedWorkshop;
    if (workshop == null) return;
    final titleCtrl = TextEditingController(text: workshop.title);
    final descCtrl = TextEditingController(text: workshop.description);
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('تعديل بيانات الورشة'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'اسم الورشة'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: descCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'وصف الورشة'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await workshop.ref.update({
      'Title': titleCtrl.text.trim(),
      'Description': descCtrl.text.trim(),
      'DateUpdate': DateTime.now().toIso8601String(),
    });
    if (!mounted) return;
    setState(() {
      _approvedWorkshop = _WorkshopRecord(
        ref: workshop.ref,
        id: workshop.id,
        title: titleCtrl.text.trim(),
        description: descCtrl.text.trim(),
        ownerName: workshop.ownerName,
        imagePath: workshop.imagePath,
      );
    });
  }

  String _extractWorkshopImagePath(Map<String, dynamic> m) {
    final storeImg = m['StoreImgLogo'];
    if (storeImg is Map) {
      final filename = (storeImg['filename'] ?? '').toString().trim();
      if (filename.isNotEmpty) return filename;
    }
    final userImg = m['UserImg'];
    if (userImg is Map) {
      final filename = (userImg['filename'] ?? '').toString().trim();
      if (filename.isNotEmpty) return filename;
    }
    return '';
  }

  DateTime _parseAskSortDate(Map<String, dynamic> m) {
    for (final key in ['AskLastActivityAt', 'DateUpdate', 'DateCreated', 'createdAt']) {
      final raw = m[key];
      if (raw is Timestamp) return raw.toDate();
      if (raw is String && raw.isNotEmpty) {
        final dt = DateTime.tryParse(raw);
        if (dt != null) return dt;
      }
    }
    return DateTime.fromMillisecondsSinceEpoch(0);
  }

  Future<void> _openAskDetail(_AskRecord ask) async {
    if (_approvedWorkshop == null) return;
    await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => WorkshopAskDetailScreen(
          askRef: ask.ref,
          askId: ask.id,
          title: ask.title,
          description: ask.description,
          userName: ask.userName,
          askOwnerUserId: ask.ownerUserId,
          workshopOwnerName: _approvedWorkshop!.ownerName,
          allowWorkshopReply: true,
        ),
      ),
    );
    if (mounted) {
      _loadData(silentRefresh: true);
    }
  }

  bool _hasLongWorkshopText(_WorkshopRecord w) {
    final summary = '${w.title} ${w.description} ${w.ownerName}'.trim();
    return summary.length > 110 || w.description.contains('\n');
  }

  String _formatPostDate(DateTime? dt) {
    if (dt == null) return '';
    final local = dt.toLocal();
    return '${local.year}/${local.month.toString().padLeft(2, '0')}/${local.day.toString().padLeft(2, '0')} '
        '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildPostCard(WorkshopPostItem post) {
    final hasImage = post.postImagePath.trim().isNotEmpty;
    final hasText = post.description.trim().isNotEmpty;
    final workshopImg = post.workshopImagePath.trim();
    final auth = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final userId = auth.userApp.id.toString().trim();
    final isMine = userId.isNotEmpty &&
        (post.workshopOwnerId == userId ||
            (_approvedWorkshop != null && post.workshopId == _approvedWorkshop!.id));

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: workshopImg.isNotEmpty
                      ? NetworkImage(firebaseUploadPublicUrl(workshopImg))
                      : null,
                  child: workshopImg.isEmpty
                      ? const Icon(Icons.home_repair_service_rounded, size: 20)
                      : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.workshopName.isEmpty ? 'ورشة' : post.workshopName,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                      if (post.workshopOwnerName.trim().isNotEmpty)
                        Text(
                          post.workshopOwnerName,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            color: Colors.grey.shade700,
                          ),
                        ),
                    ],
                  ),
                ),
                if (post.createdAt != null)
                  Text(
                    _formatPostDate(post.createdAt),
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 11,
                      color: Colors.grey.shade600,
                    ),
                  ),
              ],
            ),
            if (hasText) ...[
              const SizedBox(height: 10),
              Text(
                post.description,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  height: 1.45,
                  fontSize: 15,
                ),
              ),
            ],
            if (hasImage) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  firebaseUploadPublicUrl(post.postImagePath),
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 120,
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: Icon(Icons.broken_image_outlined),
                    ),
                  ),
                ),
              ),
            ],
            if (isMine) ...[
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () => _openEditPost(post),
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text(
                      'تعديل',
                      style: TextStyle(fontFamily: 'Cairo'),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _deletePost(post),
                    icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
                    label: const Text(
                      'حذف',
                      style: TextStyle(fontFamily: 'Cairo', color: Colors.red),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _openEditPost(WorkshopPostItem post) async {
    final w = _approvedWorkshop;
    if (w == null) return;
    final ok = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => WorkshopPostCreateScreen(
          workshopId: w.id,
          workshopName: w.title,
          workshopOwnerName: w.ownerName,
          workshopImagePath: w.imagePath,
          editingPost: post,
        ),
      ),
    );
    if (ok == true && mounted) {
      _loadData(silentRefresh: true);
    }
  }

  Future<void> _deletePost(WorkshopPostItem post) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(
          'حذف المنشور',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
        ),
        content: const Text(
          'هل تريد حذف هذا المنشور نهائياً؟',
          textDirection: TextDirection.rtl,
          style: TextStyle(fontFamily: 'Cairo'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await _postsRepo.deletePost(post.id);
      if (!mounted) return;
      setState(() {
        _posts.removeWhere((p) => p.id == post.id);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حذف المنشور')),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر حذف المنشور')),
        );
      }
    }
  }

  Future<void> _openCreatePost() async {
    final w = _approvedWorkshop;
    if (w == null) return;
    final ok = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => WorkshopPostCreateScreen(
          workshopId: w.id,
          workshopName: w.title,
          workshopOwnerName: w.ownerName,
          workshopImagePath: w.imagePath,
        ),
      ),
    );
    if (ok == true && mounted) {
      _loadData(silentRefresh: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final hasAccount = auth.userApp.token.toString().isNotEmpty;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'الورش',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
        ),
      ),
      body: Consumer<GSpecialLocalDataProvider>(
        builder: (context, g, _) {
          if (_loading) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Center(
                child: _approvedWorkshop == null
                    ? const Text(
                        'لا توجد ورشة مقبولة لك حالياً',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
                      )
                    : Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            children: [
                              Text(
                                _approvedWorkshop!.title.isEmpty
                                    ? 'ورشتك'
                                    : _approvedWorkshop!.title,
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.w900,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _approvedWorkshop!.description,
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontFamily: 'Cairo'),
                              ),
                              const SizedBox(height: 8),
                              OutlinedButton.icon(
                                onPressed: _editWorkshop,
                                icon: const Icon(Icons.edit_outlined),
                                label: const Text(
                                  'تعديل اسم الورشة والوصف',
                                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
                                ),
                              ),
                              const SizedBox(height: 8),
                              ElevatedButton.icon(
                                onPressed: _openCreatePost,
                                icon: const Icon(Icons.post_add_rounded),
                                label: const Text(
                                  'نشر منشور',
                                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 14),
              const Text(
                'منشورات الورش',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900, fontSize: 16),
              ),
              const SizedBox(height: 8),
              if (_posts.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Text(
                      'لا توجد منشورات حالياً.',
                      style: TextStyle(fontFamily: 'Cairo'),
                    ),
                  ),
                )
              else
                ..._posts.map(_buildPostCard),
              if (_approvedWorkshop == null) ...[
                const SizedBox(height: 12),
                const Text(
                  'الورش المقبولة',
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900, fontSize: 16),
                ),
                const SizedBox(height: 8),
                if (_allApprovedWorkshops.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        'لا توجد ورش مقبولة حالياً.',
                        style: TextStyle(fontFamily: 'Cairo'),
                      ),
                    ),
                  ),
                ..._allApprovedWorkshops.map((w) {
                  final isExpanded = _expandedWorkshopIds.contains(w.id);
                  final hasLongText = _hasLongWorkshopText(w);
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      w.title.isEmpty ? 'ورشة بدون اسم' : w.title,
                                      style: const TextStyle(
                                        fontFamily: 'Cairo',
                                        fontWeight: FontWeight.w900,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'المالك: ${w.ownerName.isEmpty ? "-" : w.ownerName}',
                                      style: TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 12,
                                        color: Colors.grey.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  width: 72,
                                  height: 72,
                                  color: Colors.grey.shade200,
                                  child: w.imagePath.isEmpty
                                      ? const Icon(
                                          Icons.home_repair_service_rounded,
                                          color: Colors.black54,
                                        )
                                      : Image.network(
                                          firebaseUploadPublicUrl(w.imagePath),
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) => const Icon(
                                            Icons.broken_image_outlined,
                                            color: Colors.black54,
                                          ),
                                        ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: isExpanded ? null : 44,
                            child: Text(
                              w.description.isEmpty ? 'بدون وصف' : w.description,
                              maxLines: isExpanded ? null : 2,
                              overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                height: 1.4,
                              ),
                            ),
                          ),
                          if (hasLongText) ...[
                            const SizedBox(height: 6),
                            Align(
                              alignment: Alignment.center,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(20),
                                onTap: () {
                                  setState(() {
                                    if (isExpanded) {
                                      _expandedWorkshopIds.remove(w.id);
                                    } else {
                                      _expandedWorkshopIds.add(w.id);
                                    }
                                  });
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                                  child: Icon(
                                    isExpanded
                                        ? Icons.keyboard_arrow_up_rounded
                                        : Icons.keyboard_arrow_down_rounded,
                                    size: 20,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                }),
              ],
              if (_approvedWorkshop != null) ...[
                const SizedBox(height: 14),
                const Text(
                  'الأسئلة',
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900, fontSize: 16),
                ),
                const SizedBox(height: 8),
                if (_asks.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        'لا توجد أسئلة حالياً.',
                        style: TextStyle(fontFamily: 'Cairo'),
                      ),
                    ),
                  ),
                ..._asks.map((ask) {
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => _openAskDetail(ask),
                      child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.indigo.withOpacity(0.12),
                                child: const Icon(
                                  Icons.person_outline,
                                  color: Colors.indigo,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      ask.userName.isEmpty ? 'مستخدم' : ask.userName,
                                      style: const TextStyle(
                                        fontFamily: 'Cairo',
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    const Text(
                                      'سؤال جديد',
                                      style: TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 12,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: const Text(
                                  'محادثة',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            ask.title,
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                            ),
                          ),
                          if (ask.description.trim().isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Text(
                                ask.description,
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  height: 1.45,
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () => _openAskDetail(ask),
                              icon: const Icon(Icons.reply_all_rounded),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.indigo,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              label: const Text(
                                'رد على السؤال',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    ),
                  );
                }),
              ],
            ],
          );
        },
      ),
      floatingActionButton: hasAccount
          ? FloatingActionButton.extended(
              onPressed: () async {
                if (_approvedWorkshop != null) {
                  await _openCreatePost();
                  return;
                }
                final created = await Navigator.of(context).push<bool>(
                  MaterialPageRoute<bool>(
                    builder: (_) => const WorkshopRegisterScreen(),
                  ),
                );
                if (created == true && mounted) {
                  _loadData();
                }
              },
              icon: Icon(
                _approvedWorkshop != null
                    ? Icons.post_add_rounded
                    : Icons.add_business_rounded,
              ),
              label: Text(
                _approvedWorkshop != null ? 'نشر منشور' : 'إضافة ورشة',
                style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
              ),
            )
          : null,
    );
  }
}

class _WorkshopRecord {
  final DocumentReference<Map<String, dynamic>> ref;
  final String id;
  final String title;
  final String description;
  final String ownerName;
  final String imagePath;
  final List<String> categoryIds;
  final List<String> carTypeIds;
  _WorkshopRecord({
    required this.ref,
    required this.id,
    required this.title,
    required this.description,
    required this.ownerName,
    required this.imagePath,
    this.categoryIds = const [],
    this.carTypeIds = const [],
  });
}

class _AskRecord {
  final DocumentReference<Map<String, dynamic>> ref;
  final String id;
  final String title;
  final String description;
  final String userName;
  final String ownerUserId;
  final DateTime sortDate;
  _AskRecord({
    required this.ref,
    required this.id,
    required this.title,
    required this.description,
    required this.userName,
    required this.ownerUserId,
    required this.sortDate,
  });
}
