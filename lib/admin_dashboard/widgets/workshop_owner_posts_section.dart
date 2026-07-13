import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/models/workshop_post_item.dart';

class WorkshopOwnerPostsSection extends StatefulWidget {
  final AdminDashboardProvider admin;
  const WorkshopOwnerPostsSection({super.key, required this.admin});

  @override
  State<WorkshopOwnerPostsSection> createState() =>
      _WorkshopOwnerPostsSectionState();
}

class _WorkshopOwnerPostsSectionState extends State<WorkshopOwnerPostsSection> {
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.admin.loadWorkshopOwnerPosts();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete(BuildContext context, WorkshopPostItem post) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف المنشور', style: TextStyle(fontFamily: 'Cairo')),
        content: Text(
          'حذف منشور «${post.workshopName.isEmpty ? post.workshopOwnerName : post.workshopName}» نهائياً؟',
          style: const TextStyle(fontFamily: 'Cairo'),
        ),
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
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    await widget.admin.deleteWorkshopOwnerPost(post.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حذف المنشور')),
    );
  }

  String _formatDate(DateTime? dt) {
    if (dt == null) return '';
    final l = dt.toLocal();
    return '${l.year}/${l.month.toString().padLeft(2, '0')}/${l.day.toString().padLeft(2, '0')} '
        '${l.hour.toString().padLeft(2, '0')}:${l.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final admin = widget.admin;
    final rows = admin.filteredWorkshopOwnerPosts;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'منشورات الورش',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w900,
                    fontSize: 22,
                  ),
                ),
              ),
              Text(
                '${rows.length} منشور',
                style: const TextStyle(fontFamily: 'Cairo', color: Colors.black54),
              ),
              const SizedBox(width: 12),
              ElevatedButton.icon(
                onPressed: admin.workshopOwnerPostsLoading
                    ? null
                    : () => admin.loadWorkshopOwnerPosts(),
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('تحديث'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _searchCtrl,
            onChanged: (v) {
              admin.workshopOwnerPostsSearch = v;
              setState(() {});
            },
            decoration: const InputDecoration(
              labelText: 'بحث باسم الورشة أو صاحبها أو نص المنشور',
              prefixIcon: Icon(Icons.search_rounded),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          if (admin.workshopOwnerPostsLoading)
            const Expanded(
              child: Center(child: CircularProgressIndicator()),
            )
          else if (rows.isEmpty)
            const Expanded(
              child: Center(
                child: Text(
                  'لا توجد منشورات ورش',
                  style: TextStyle(fontFamily: 'Cairo'),
                ),
              ),
            )
          else
            Expanded(
              child: ListView.separated(
                itemCount: rows.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final post = rows[index];
                  final workshopImg = post.workshopImagePath.trim();
                  final postImg = post.postImagePath.trim();
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundImage: workshopImg.isNotEmpty
                                    ? NetworkImage(
                                        firebaseUploadPublicUrl(workshopImg),
                                      )
                                    : null,
                                child: workshopImg.isEmpty
                                    ? const Icon(Icons.storefront_outlined)
                                    : null,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      post.workshopName.isEmpty
                                          ? 'ورشة'
                                          : post.workshopName,
                                      style: const TextStyle(
                                        fontFamily: 'Cairo',
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    Text(
                                      post.workshopOwnerName.isEmpty
                                          ? post.workshopOwnerId
                                          : post.workshopOwnerName,
                                      style: const TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 12,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                _formatDate(post.createdAt),
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 11,
                                  color: Colors.black45,
                                ),
                              ),
                            ],
                          ),
                          if (post.description.trim().isNotEmpty) ...[
                            const SizedBox(height: 10),
                            Text(
                              post.description,
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                height: 1.45,
                              ),
                            ),
                          ],
                          if (postImg.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                firebaseUploadPublicUrl(postImg),
                                height: 180,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const SizedBox(
                                  height: 80,
                                  child: Center(
                                    child: Icon(Icons.broken_image_outlined),
                                  ),
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.red.shade700,
                              ),
                              onPressed: () => _confirmDelete(context, post),
                              icon: const Icon(Icons.delete_outline_rounded),
                              label: const Text(
                                'حذف المنشور',
                                style: TextStyle(fontFamily: 'Cairo'),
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
        ],
      ),
    );
  }
}
