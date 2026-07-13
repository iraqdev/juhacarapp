import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/ask_juha_public_repository.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/ask_juha_public_repository.dart';

/// عرض جميع أسئلة المستخدمين والردود للقراءة فقط (بدون تفاعل).
class AskJuhaPublicScreen extends StatefulWidget {
  const AskJuhaPublicScreen({super.key});

  @override
  State<AskJuhaPublicScreen> createState() => _AskJuhaPublicScreenState();
}

class _AskJuhaPublicScreenState extends State<AskJuhaPublicScreen> {
  final _repo = AskJuhaPublicRepository();
  bool _loading = true;
  List<PublicAskItem> _items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final items = await _repo.fetchAllPublicAsks();
    if (!mounted) return;
    setState(() {
      _items = items;
      _loading = false;
    });
  }

  List<_ThreadLine> _threadFor(PublicAskItem item) {
    final out = <_ThreadLine>[];
    final legacy = item.legacyWorkshopReply.trim();
    final hasLegacyInComments = item.comments.any(
      (c) => c.authorRole == 'workshop' && c.text.trim() == legacy,
    );
    if (legacy.isNotEmpty && !hasLegacyInComments) {
      out.add(
        _ThreadLine(
          authorName:
              item.legacyWorkshopReplyBy.isEmpty ? 'ورشة' : item.legacyWorkshopReplyBy,
          authorRole: 'workshop',
          text: legacy,
        ),
      );
    }
    for (final c in item.comments) {
      out.add(
        _ThreadLine(
          authorName: c.authorName,
          authorRole: c.authorRole,
          text: c.text,
        ),
      );
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'الأسئلة العامة',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            onPressed: _loading ? null : _load,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: _items.isEmpty
                  ? ListView(
                      children: const [
                        SizedBox(height: 120),
                        Center(
                          child: Text(
                            'لا توجد أسئلة عامة حالياً',
                            style: TextStyle(fontFamily: 'Cairo'),
                          ),
                        ),
                      ],
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
                      itemCount: _items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = _items[index];
                        final thread = _threadFor(item);
                        return Card(
                          elevation: 1.5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.person_outline,
                                        size: 20, color: Colors.indigo),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        item.userName.isEmpty
                                            ? 'مستخدم'
                                            : item.userName,
                                        style: const TextStyle(
                                          fontFamily: 'Cairo',
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: const Text(
                                        'عرض فقط',
                                        style: TextStyle(
                                          fontFamily: 'Cairo',
                                          fontSize: 11,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                if (item.imagePath != null &&
                                    item.imagePath!.isNotEmpty) ...[
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.network(
                                      firebaseUploadPublicUrl(item.imagePath!),
                                      height: 160,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) =>
                                          const SizedBox.shrink(),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                ],
                                Text(
                                  item.title,
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                    fontFamily: 'Cairo',
                                    fontWeight: FontWeight.w900,
                                    fontSize: 16,
                                  ),
                                ),
                                if (item.description.trim().isNotEmpty &&
                                    item.description.trim() !=
                                        item.title.trim()) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    item.description,
                                    textAlign: TextAlign.right,
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      color: Colors.grey.shade700,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                                if (thread.isNotEmpty) ...[
                                  const SizedBox(height: 12),
                                  const Divider(height: 1),
                                  const SizedBox(height: 10),
                                  const Text(
                                    'الردود',
                                    textAlign: TextAlign.right,
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ...thread.map(_buildReplyLine),
                                ] else
                                  Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: Text(
                                      'لا توجد ردود بعد',
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                        fontFamily: 'Cairo',
                                        color: Colors.grey.shade600,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
    );
  }

  Widget _buildReplyLine(_ThreadLine line) {
    final isWorkshop = line.authorRole == 'workshop';
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: isWorkshop
            ? Colors.indigo.withValues(alpha: 0.07)
            : Colors.green.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${line.authorName} · ${isWorkshop ? 'ورشة' : 'صاحب السؤال'}',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w700,
              fontSize: 12,
              color: isWorkshop ? Colors.indigo : Colors.green.shade800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            line.text,
            textAlign: TextAlign.right,
            style: const TextStyle(fontFamily: 'Cairo', height: 1.4),
          ),
        ],
      ),
    );
  }
}

class _ThreadLine {
  final String authorName;
  final String authorRole;
  final String text;

  const _ThreadLine({
    required this.authorName,
    required this.authorRole,
    required this.text,
  });
}
