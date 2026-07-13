import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';
import 'package:juhacar/admin_dashboard/widgets/ask_juha_edit_dialog.dart';

class AskJuhaSection extends StatefulWidget {
  final AdminDashboardProvider admin;
  const AskJuhaSection({super.key, required this.admin});

  @override
  State<AskJuhaSection> createState() => _AskJuhaSectionState();
}

class _AskJuhaSectionState extends State<AskJuhaSection> {
  final TextEditingController _searchCtrl = TextEditingController();
  String? _expandedId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.admin.loadAskJuhaQuestions();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<bool> _confirm(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
  }) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(title, style: const TextStyle(fontFamily: 'Cairo')),
            content: Text(message, style: const TextStyle(fontFamily: 'Cairo')),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('إلغاء'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade700,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(confirmLabel),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _banUser(
    BuildContext context,
    String userId,
    String label,
  ) async {
    if (userId.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لا يوجد معرّف مستخدم لهذا الحساب')),
      );
      return;
    }
    final ok = await _confirm(
      context,
      title: 'حظر الحساب',
      message: 'حظر حساب $label من تسجيل الدخول؟',
      confirmLabel: 'حظر',
    );
    if (!ok || !context.mounted) return;
    await widget.admin.setAppUserBanned(id: userId, banned: true);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حظر الحساب من تسجيل الدخول')),
    );
  }

  String _statusLabel(String action) {
    final a = action.toLowerCase();
    if (a == 'accept') return 'مقبول';
    if (a == 'reject') return 'مرفوض';
    return 'قيد المراجعة';
  }

  Color _statusColor(String action) {
    final a = action.toLowerCase();
    if (a == 'accept') return Colors.green.shade700;
    if (a == 'reject') return Colors.red.shade700;
    return Colors.orange.shade800;
  }

  @override
  Widget build(BuildContext context) {
    final admin = widget.admin;
    final rows = admin.filteredAskJuhaQuestions();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'اسأل جحا — الأسئلة والردود',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                ),
              ),
            ),
            Text(
              '${rows.length} سؤال',
              style: const TextStyle(fontFamily: 'Cairo', color: Colors.black54),
            ),
            const SizedBox(width: 12),
            OutlinedButton.icon(
              onPressed: admin.askJuhaLoading
                  ? null
                  : () => admin.loadAskJuhaQuestions(),
              icon: const Icon(Icons.refresh),
              label: const Text('تحديث'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _searchCtrl,
          decoration: const InputDecoration(
            labelText: 'بحث في الأسئلة',
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(),
            isDense: true,
          ),
          onChanged: (v) {
            admin.askJuhaSearch = v;
            setState(() {});
          },
        ),
        const SizedBox(height: 12),
        if (admin.askJuhaLoading)
          const Expanded(child: Center(child: CircularProgressIndicator()))
        else if (rows.isEmpty)
          const Expanded(
            child: Center(
              child: Text(
                'لا توجد أسئلة',
                style: TextStyle(fontFamily: 'Cairo', fontSize: 16),
              ),
            ),
          )
        else
          Expanded(
            child: ListView.separated(
              itemCount: rows.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final q = rows[i];
                final replies = admin.askJuhaReplies[q.id] ?? const [];
                final expanded = _expandedId == q.id;
                final status = q.actionBackOffice;

                return Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ListTile(
                        title: Text(
                          q.title.isNotEmpty ? q.title : 'سؤال بدون عنوان',
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text(
                              q.userName.isNotEmpty
                                  ? q.userName
                                  : 'مستخدم غير معروف',
                              style: const TextStyle(fontFamily: 'Cairo'),
                            ),
                            Text(
                              AdminDashboardProvider.formatUserTimestamp(
                                q.data['DateCreated'],
                              ),
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 11,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                        trailing: Wrap(
                          spacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Chip(
                              label: Text(
                                _statusLabel(status),
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 11,
                                  color: Colors.white,
                                ),
                              ),
                              backgroundColor: _statusColor(status),
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                            ),
                            Chip(
                              label: Text(
                                '${replies.length} رد',
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 11,
                                ),
                              ),
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                            ),
                            IconButton(
                              icon: Icon(
                                expanded ? Icons.expand_less : Icons.expand_more,
                              ),
                              onPressed: () {
                                setState(() {
                                  _expandedId = expanded ? null : q.id;
                                });
                              },
                            ),
                          ],
                        ),
                        onTap: () {
                          setState(() {
                            _expandedId = expanded ? null : q.id;
                          });
                        },
                      ),
                      if (expanded)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Divider(),
                              SelectableText(
                                q.description.isNotEmpty
                                    ? q.description
                                    : '—',
                                style: const TextStyle(fontFamily: 'Cairo'),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'صاحب السؤال: ${q.userName} (${q.userId})',
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: () async {
                                      final ok = await showAskJuhaEditDialog(
                                        context: context,
                                        admin: admin,
                                        question: q,
                                      );
                                      if (!context.mounted) return;
                                      if (ok) {
                                        setState(() {});
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text('تم تعديل السؤال'),
                                          ),
                                        );
                                      }
                                    },
                                    icon: const Icon(Icons.edit_outlined),
                                    label: const Text('تعديل السؤال'),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: () => _banUser(
                                      context,
                                      q.userId,
                                      q.userName,
                                    ),
                                    icon: const Icon(Icons.block, color: Colors.red),
                                    label: const Text('حظر صاحب السؤال'),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: () async {
                                      final ok = await _confirm(
                                        context,
                                        title: 'حذف السؤال',
                                        message:
                                            'حذف السؤال وجميع ردوده المرتبطة؟',
                                        confirmLabel: 'حذف',
                                      );
                                      if (!ok || !context.mounted) return;
                                      await admin.deleteAskJuhaQuestion(
                                        id: q.id,
                                        collection: q.collection,
                                      );
                                      if (!context.mounted) return;
                                      setState(() => _expandedId = null);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text('تم حذف السؤال'),
                                        ),
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.delete_forever,
                                      color: Colors.red,
                                    ),
                                    label: const Text('حذف السؤال'),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'الردود',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.w900,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 8),
                              if (replies.isEmpty)
                                const Text(
                                  'لا توجد ردود بعد',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    color: Colors.black54,
                                  ),
                                )
                              else
                                ...replies.map((r) {
                                  final kindLabel =
                                      r.kind == AdminAskReplyKind.workshop
                                          ? 'رد ورشة'
                                          : 'رد محادثة';
                                  return Card(
                                    margin: const EdgeInsets.only(bottom: 8),
                                    color: Colors.grey.shade50,
                                    child: Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          Row(
                                            children: [
                                              Chip(
                                                label: Text(
                                                  kindLabel,
                                                  style: const TextStyle(
                                                    fontFamily: 'Cairo',
                                                    fontSize: 11,
                                                  ),
                                                ),
                                                visualDensity:
                                                    VisualDensity.compact,
                                                padding: EdgeInsets.zero,
                                              ),
                                              const Spacer(),
                                              if (r.timestamp.isNotEmpty)
                                                Text(
                                                  r.timestamp,
                                                  style: const TextStyle(
                                                    fontFamily: 'Cairo',
                                                    fontSize: 11,
                                                    color: Colors.black54,
                                                  ),
                                                ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          SelectableText(
                                            r.content,
                                            style: const TextStyle(
                                              fontFamily: 'Cairo',
                                            ),
                                          ),
                                          if (r.senderId.isNotEmpty) ...[
                                            const SizedBox(height: 6),
                                            Text(
                                              'صاحب الرد: ${r.senderId}',
                                              style: const TextStyle(
                                                fontFamily: 'Cairo',
                                                fontSize: 11,
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ],
                                          const SizedBox(height: 8),
                                          Wrap(
                                            spacing: 8,
                                            children: [
                                              OutlinedButton.icon(
                                                onPressed: () async {
                                                  final ok =
                                                      await showAskJuhaReplyEditDialog(
                                                    context: context,
                                                    admin: admin,
                                                    reply: r,
                                                  );
                                                  if (!context.mounted) return;
                                                  if (ok) {
                                                    setState(() {});
                                                    ScaffoldMessenger.of(
                                                      context,
                                                    ).showSnackBar(
                                                      const SnackBar(
                                                        content: Text(
                                                          'تم تعديل الرد',
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                },
                                                icon: const Icon(
                                                  Icons.edit_outlined,
                                                  size: 18,
                                                ),
                                                label: const Text('تعديل'),
                                              ),
                                              if (r.senderId.isNotEmpty)
                                                OutlinedButton.icon(
                                                  onPressed: () => _banUser(
                                                    context,
                                                    r.senderId,
                                                    r.senderId,
                                                  ),
                                                  icon: const Icon(
                                                    Icons.block,
                                                    size: 18,
                                                    color: Colors.red,
                                                  ),
                                                  label: const Text('حظر صاحب الرد'),
                                                ),
                                              OutlinedButton.icon(
                                                onPressed: () async {
                                                  final ok = await _confirm(
                                                    context,
                                                    title: 'حذف الرد',
                                                    message: 'حذف هذا الرد؟',
                                                    confirmLabel: 'حذف',
                                                  );
                                                  if (!ok || !context.mounted) {
                                                    return;
                                                  }
                                                  await admin.deleteAskJuhaReply(
                                                    r,
                                                  );
                                                  if (!context.mounted) return;
                                                  setState(() {});
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    const SnackBar(
                                                      content: Text('تم حذف الرد'),
                                                    ),
                                                  );
                                                },
                                                icon: const Icon(
                                                  Icons.delete_outline,
                                                  size: 18,
                                                  color: Colors.red,
                                                ),
                                                label: const Text('حذف'),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                            ],
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
