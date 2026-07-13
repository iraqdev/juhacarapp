import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';
import 'package:juhacar/admin_dashboard/widgets/user_edit_dialog.dart';

enum _UsersFilter { all, active, banned }

class UsersSection extends StatefulWidget {
  final AdminDashboardProvider admin;
  const UsersSection({super.key, required this.admin});

  @override
  State<UsersSection> createState() => _UsersSectionState();
}

class _UsersSectionState extends State<UsersSection> {
  final TextEditingController _searchCtrl = TextEditingController();
  _UsersFilter _filter = _UsersFilter.all;
  String? _expandedUserId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.admin.loadAppUsers();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  bool? _bannedFilter() {
    switch (_filter) {
      case _UsersFilter.all:
        return null;
      case _UsersFilter.active:
        return false;
      case _UsersFilter.banned:
        return true;
    }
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

  Future<void> _deleteUser(BuildContext context, String id, String name) async {
    final ok = await _confirm(
      context,
      title: 'حذف الحساب',
      message: 'هل تريد حذف حساب «$name» نهائياً من قاعدة البيانات؟',
      confirmLabel: 'حذف',
    );
    if (!ok || !context.mounted) return;
    await widget.admin.deleteAppUser(id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حذف الحساب')),
    );
  }

  Future<void> _toggleBan(
    BuildContext context,
    String id,
    String name,
    bool currentlyBanned,
  ) async {
    final ban = !currentlyBanned;
    final ok = await _confirm(
      context,
      title: ban ? 'حظر الحساب' : 'إلغاء الحظر',
      message: ban
          ? 'هل تريد حظر حساب «$name»؟ لن يتمكن من استخدام التطبيق.'
          : 'هل تريد إلغاء حظر حساب «$name»؟',
      confirmLabel: ban ? 'حظر' : 'إلغاء الحظر',
    );
    if (!ok || !context.mounted) return;
    await widget.admin.setAppUserBanned(id: id, banned: ban);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ban ? 'تم حظر الحساب' : 'تم إلغاء الحظر')),
    );
  }

  Widget _detailRow(String label, String value) {
    if (value.trim().isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w700,
                color: Colors.black54,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final admin = widget.admin;
    final rows = admin.filteredAppUsers(bannedOnly: _bannedFilter());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'المستخدمين',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                ),
              ),
            ),
            Text(
              '${rows.length} / ${admin.appUsers.length}',
              style: const TextStyle(fontFamily: 'Cairo', color: Colors.black54),
            ),
            const SizedBox(width: 12),
            OutlinedButton.icon(
              onPressed: admin.usersLoading ? null : () => admin.loadAppUsers(),
              icon: const Icon(Icons.refresh),
              label: const Text('تحديث'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 280,
              child: TextField(
                controller: _searchCtrl,
                decoration: const InputDecoration(
                  labelText: 'بحث (اسم، جوال، بريد، معرّف)',
                  prefixIcon: Icon(Icons.search),
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) {
                  admin.usersSearch = v;
                  setState(() {});
                },
              ),
            ),
            SegmentedButton<_UsersFilter>(
              segments: const [
                ButtonSegment(
                  value: _UsersFilter.all,
                  label: Text('الكل', style: TextStyle(fontFamily: 'Cairo')),
                ),
                ButtonSegment(
                  value: _UsersFilter.active,
                  label: Text('نشط', style: TextStyle(fontFamily: 'Cairo')),
                ),
                ButtonSegment(
                  value: _UsersFilter.banned,
                  label: Text('محظور', style: TextStyle(fontFamily: 'Cairo')),
                ),
              ],
              selected: {_filter},
              onSelectionChanged: (s) {
                setState(() => _filter = s.first);
              },
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (admin.usersLoading)
          const Expanded(
            child: Center(child: CircularProgressIndicator()),
          )
        else if (rows.isEmpty)
          const Expanded(
            child: Center(
              child: Text(
                'لا يوجد مستخدمون',
                style: TextStyle(fontFamily: 'Cairo', fontSize: 16),
              ),
            ),
          )
        else
          Expanded(
            child: ListView.separated(
              itemCount: rows.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final doc = rows[i];
                final m = doc.data();
                final id = doc.id;
                final name = (m['NameUser'] ?? 'بدون اسم').toString();
                final mobile = (m['MobileUser'] ?? '').toString();
                final email = (m['EmailUser'] ?? '').toString();
                final role = (m['role'] ?? 'user').toString();
                final banned = m['isLock'] == true;
                final online = m['online'] == true;
                final avatar = AdminDashboardProvider.appUserAvatarUrl(m);
                final expanded = _expandedUserId == id;

                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          backgroundImage:
                              avatar.isNotEmpty ? NetworkImage(avatar) : null,
                          child: avatar.isEmpty
                              ? Text(
                                  name.isNotEmpty ? name[0] : '?',
                                  style: const TextStyle(fontFamily: 'Cairo'),
                                )
                              : null,
                        ),
                        title: Text(
                          name,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        subtitle: Text(
                          [
                            if (mobile.isNotEmpty) mobile,
                            if (email.isNotEmpty) email,
                            role,
                          ].join(' · '),
                          style: const TextStyle(fontFamily: 'Cairo', fontSize: 12),
                        ),
                        trailing: Wrap(
                          spacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            if (banned)
                              Chip(
                                label: const Text(
                                  'محظور',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 11,
                                    color: Colors.white,
                                  ),
                                ),
                                backgroundColor: Colors.red.shade700,
                                visualDensity: VisualDensity.compact,
                                padding: EdgeInsets.zero,
                              )
                            else if (online)
                              Chip(
                                label: const Text(
                                  'متصل',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 11,
                                  ),
                                ),
                                backgroundColor: Colors.green.shade100,
                                visualDensity: VisualDensity.compact,
                                padding: EdgeInsets.zero,
                              ),
                            IconButton(
                              tooltip: 'تفاصيل',
                              icon: Icon(
                                expanded
                                    ? Icons.expand_less
                                    : Icons.expand_more,
                              ),
                              onPressed: () {
                                setState(() {
                                  _expandedUserId = expanded ? null : id;
                                });
                              },
                            ),
                          ],
                        ),
                        onTap: () {
                          setState(() {
                            _expandedUserId = expanded ? null : id;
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
                              _detailRow('المعرّف', id),
                              _detailRow('الاسم', name),
                              _detailRow('الجوال', mobile),
                              _detailRow('البريد', email),
                              _detailRow('الدور', role),
                              _detailRow(
                                'المحافظة',
                                (m['RegionCode'] ?? '').toString(),
                              ),
                              _detailRow(
                                'العنوان',
                                (m['FullAddress'] ?? '').toString(),
                              ),
                              _detailRow(
                                'الجنس',
                                (m['GenderUser'] ?? '').toString(),
                              ),
                              _detailRow(
                                'تاريخ الميلاد',
                                (m['BirthDayUser'] ?? '').toString(),
                              ),
                              _detailRow(
                                'رقم الهوية',
                                (m['CivilIdentityNumber'] ?? '').toString(),
                              ),
                              _detailRow(
                                'اسم المتجر',
                                (m['StoreName'] ?? '').toString(),
                              ),
                              _detailRow(
                                'معرّف المتجر',
                                (m['StoreID'] ?? '').toString(),
                              ),
                              _detailRow(
                                'المنصة',
                                (m['platformStr'] ?? '').toString(),
                              ),
                              _detailRow(
                                'الجهاز',
                                (m['idDevice'] ?? '').toString(),
                              ),
                              _detailRow(
                                'اللغة',
                                (m['LangApp'] ?? '').toString(),
                              ),
                              _detailRow(
                                'تاريخ الإنشاء',
                                AdminDashboardProvider.formatUserTimestamp(
                                  m['created'],
                                ),
                              ),
                              _detailRow(
                                'آخر جلسة',
                                AdminDashboardProvider.formatUserTimestamp(
                                  m['lastchangesession'],
                                ),
                              ),
                              _detailRow(
                                'حالة الإدارة',
                                banned ? 'محظور' : 'نشط',
                              ),
                              _detailRow(
                                'StatusFromAdmin',
                                (m['StatusFromAdmin'] ?? 0).toString(),
                              ),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: () async {
                                      final ok = await showUserEditDialog(
                                        context: context,
                                        admin: admin,
                                        userId: id,
                                        data: m,
                                      );
                                      if (!context.mounted) return;
                                      if (ok) {
                                        setState(() {});
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text('تم حفظ التعديلات'),
                                          ),
                                        );
                                      }
                                    },
                                    icon: const Icon(Icons.edit_outlined),
                                    label: const Text('تعديل'),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: () => _toggleBan(
                                      context,
                                      id,
                                      name,
                                      banned,
                                    ),
                                    icon: Icon(
                                      banned
                                          ? Icons.lock_open_outlined
                                          : Icons.block,
                                      color: banned ? Colors.green : Colors.red,
                                    ),
                                    label: Text(
                                      banned ? 'إلغاء الحظر' : 'حظر الحساب',
                                    ),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: () =>
                                        _deleteUser(context, id, name),
                                    icon: const Icon(
                                      Icons.delete_forever,
                                      color: Colors.red,
                                    ),
                                    label: const Text('حذف الحساب'),
                                  ),
                                ],
                              ),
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
