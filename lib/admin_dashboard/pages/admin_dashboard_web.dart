import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/admin_dashboard/providers/admin_auth_provider.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';
import 'package:juhacar/admin_dashboard/widgets/ask_juha_section.dart';
import 'package:juhacar/admin_dashboard/widgets/car_marks_imports_section.dart';
import 'package:juhacar/admin_dashboard/widgets/product_discounts_section.dart';
import 'package:juhacar/admin_dashboard/widgets/product_imports_section.dart';
import 'package:juhacar/admin_dashboard/widgets/store_offers_section.dart';
import 'package:juhacar/admin_dashboard/widgets/users_section.dart';
import 'package:juhacar/admin_dashboard/widgets/workshop_owner_posts_section.dart';
import 'package:juhacar/constants/global_variables.dart';

enum AdminSection {
  overview,
  orders,
  settings,
  banners,
  carTradeBanners,
  discountsSlider,
  offers,
  brands,
  categories,
  carTypes,
  carMarks,
  sections,
  products,
  workshops,
  workshopOwnerPosts,
  startupHub,
  users,
  askJuha,
}

class AdminDashboardWebPage extends StatelessWidget {
  const AdminDashboardWebPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AdminAuthProvider()),
        ChangeNotifierProvider(create: (_) => AdminDashboardProvider()),
      ],
      child: const _AdminRoot(),
    );
  }
}

class _AdminRoot extends StatelessWidget {
  const _AdminRoot();

  @override
  Widget build(BuildContext context) {
    // Temporary bypass for dashboard QA/testing flow.
    // Re-enable login gate later by restoring auth check.
    // final auth = context.watch<AdminAuthProvider>();
    // if (!auth.isLoggedIn) return const _LoginView();
    return const _AdminShell();
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AdminAuthProvider>();
    return Scaffold(
      body: Center(
        child: Container(
          width: 380,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Admin Dashboard',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900, fontSize: 22),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _email,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _password,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.amber.shade700),
                  onPressed: auth.loading
                      ? null
                      : () async {
                          final ok = await auth.signIn(_email.text, _password.text);
                          if (!mounted) return;
                          if (!ok) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(auth.error ?? 'فشل تسجيل الدخول')),
                            );
                          } else {
                            await context.read<AdminDashboardProvider>().initialize();
                          }
                        },
                  child: auth.loading
                      ? const SizedBox(
                          height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('دخول', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AdminShell extends StatefulWidget {
  const _AdminShell();

  @override
  State<_AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<_AdminShell> {
  AdminSection current = AdminSection.overview;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    // Load all dashboard data on first open (especially when login is bypassed).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<AdminDashboardProvider>().initialize();
    });
  }

  Widget _buildHeader(BuildContext context, {bool showMenu = false}) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: Colors.white,
      child: Row(
        children: [
          if (showMenu)
            IconButton(
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              icon: const Icon(Icons.menu_rounded),
              tooltip: 'القائمة',
            ),
          const Expanded(
            child: Text(
              'لوحة تحكم جحا كار',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w900,
                fontSize: 20,
              ),
            ),
          ),
          TextButton.icon(
            onPressed: () => context.read<AdminAuthProvider>().signOut(),
            icon: const Icon(Icons.logout),
            label: const Text('خروج', style: TextStyle(fontFamily: 'Cairo')),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context, AdminDashboardProvider admin) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: admin.loading
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text(
                    'جاري تحميل بيانات اللوحة...',
                    style: TextStyle(fontFamily: 'Cairo', fontSize: 15),
                  ),
                ],
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if ((admin.initError ?? '').isNotEmpty) ...[
                  Material(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(10),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Icon(Icons.warning_amber_rounded,
                              color: Colors.orange.shade800),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${admin.initError}\nتم فتح اللوحة ببيانات جزئية. يمكنك إعادة التحميل.',
                              textDirection: TextDirection.rtl,
                              style: const TextStyle(fontFamily: 'Cairo'),
                            ),
                          ),
                          TextButton(
                            onPressed: () =>
                                context.read<AdminDashboardProvider>().initialize(),
                            child: const Text(
                              'إعادة التحميل',
                              style: TextStyle(fontFamily: 'Cairo'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Expanded(child: _buildSection(context, admin)),
              ],
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final admin = context.watch<AdminDashboardProvider>();
    final isNarrow = MediaQuery.of(context).size.width < 900;

    return Theme(
      data: Theme.of(context).copyWith(
        elevatedButtonTheme: const ElevatedButtonThemeData(
          style: ButtonStyle(
            minimumSize: WidgetStatePropertyAll(Size(110, 44)),
          ),
        ),
      ),
      child: isNarrow
          ? Scaffold(
              key: _scaffoldKey,
              backgroundColor: const Color(0xFFF7F7F7),
              drawer: Drawer(
                child: _Sidebar(
                  current: current,
                  onSelect: (s) {
                    setState(() => current = s);
                    Navigator.of(context).pop();
                  },
                  fullHeight: true,
                ),
              ),
              body: Column(
                children: [
                  _buildHeader(context, showMenu: true),
                  Expanded(child: _buildMainContent(context, admin)),
                ],
              ),
            )
          : Scaffold(
              backgroundColor: const Color(0xFFF7F7F7),
              body: Row(
                children: [
                  _Sidebar(
                    current: current,
                    onSelect: (s) => setState(() => current = s),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        _buildHeader(context),
                        Expanded(child: _buildMainContent(context, admin)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSection(BuildContext context, AdminDashboardProvider admin) {
    switch (current) {
      case AdminSection.overview:
        return _OverviewCards(
          totalProducts: admin.totalProducts,
          totalOrders: admin.totalOrders,
        );
      case AdminSection.orders:
        return _OrdersSection(admin: admin);
      case AdminSection.settings:
        return _SettingsSection(admin: admin);
      case AdminSection.banners:
        return _BannersSection(admin: admin);
      case AdminSection.carTradeBanners:
        return _CarTradeBannersSection(admin: admin);
      case AdminSection.discountsSlider:
        return ProductDiscountsSection(admin: admin);
      case AdminSection.offers:
        return StoreOffersSection(admin: admin);
      case AdminSection.brands:
        return _BrandsSection(admin: admin);
      case AdminSection.categories:
        return _CategoriesSection(admin: admin);
      case AdminSection.carTypes:
        return _CarTypesSection(admin: admin);
      case AdminSection.carMarks:
        return CarMarksImportsSection(admin: admin);
      case AdminSection.sections:
        return _SectionsSection(admin: admin);
      case AdminSection.products:
        return ProductImportsSection(admin: admin);
      case AdminSection.workshops:
        return _WorkshopsSection(admin: admin, mode: _WorkshopViewMode.pending);
      case AdminSection.workshopOwnerPosts:
        return WorkshopOwnerPostsSection(admin: admin);
      case AdminSection.startupHub:
        return _StartupHubSection(admin: admin);
      case AdminSection.users:
        return UsersSection(admin: admin);
      case AdminSection.askJuha:
        return AskJuhaSection(admin: admin);
    }
  }
}

class _Sidebar extends StatelessWidget {
  final AdminSection current;
  final ValueChanged<AdminSection> onSelect;
  final bool fullHeight;

  const _Sidebar({
    required this.current,
    required this.onSelect,
    this.fullHeight = false,
  });

  @override
  Widget build(BuildContext context) {
    final items = <(AdminSection, String, IconData)>[
      (AdminSection.startupHub, 'الشاشة الرئيسية', Icons.home_rounded),
      (AdminSection.overview, 'نظرة عامة', Icons.dashboard_customize_rounded),
      (AdminSection.orders, 'الطلبات', Icons.receipt_long_rounded),
      (AdminSection.users, 'المستخدمين', Icons.people_rounded),
      (AdminSection.askJuha, 'اسأل جحا', Icons.question_answer_rounded),
      (AdminSection.settings, 'الإعدادات', Icons.settings_rounded),
      (AdminSection.banners, 'البانرات', Icons.photo_library_rounded),
      (AdminSection.carTradeBanners, 'بانرات بيع وشراء السيارات', Icons.directions_car_rounded),
      (AdminSection.discountsSlider, 'التخفيضات', Icons.local_offer_rounded),
      (AdminSection.offers, 'العروض', Icons.inventory_rounded),
      (AdminSection.brands, 'العلامات التجارية', Icons.branding_watermark_rounded),
      (AdminSection.categories, 'الفئات', Icons.category_rounded),
      (AdminSection.carTypes, 'أنواع السيارات والموديلات', Icons.directions_car_filled_rounded),
      (AdminSection.carMarks, 'علامات السيارات', Icons.directions_car_rounded),
      (AdminSection.sections, 'الأقسام المخصصة', Icons.view_list_rounded),
      (AdminSection.products, 'المنتجات', Icons.inventory_2_rounded),
      (AdminSection.workshops, 'الورش', Icons.home_repair_service_rounded),
      (AdminSection.workshopOwnerPosts, 'منشورات الورش', Icons.post_add_rounded),
    ];

    return Container(
      width: fullHeight ? null : 250,
      color: const Color(0xFF1F1F1F),
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'JUHACAR ADMIN',
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
          ),
          ...items.map((e) {
            final selected = current == e.$1;
            return ListTile(
              selected: selected,
              selectedTileColor: Colors.amber.shade700.withValues(alpha: 0.2),
              leading: Icon(e.$3, color: selected ? Colors.amber : Colors.white70),
              title: Text(
                e.$2,
                style: TextStyle(
                  color: selected ? Colors.amber : Colors.white,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w700,
                ),
              ),
              onTap: () => onSelect(e.$1),
            );
          }),
        ],
      ),
    );
  }
}

class _OverviewCards extends StatelessWidget {
  final int totalProducts;
  final int totalOrders;

  const _OverviewCards({required this.totalProducts, required this.totalOrders});

  @override
  Widget build(BuildContext context) {
    Widget card(String title, int value, IconData icon) {
      return Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.amber.shade100,
                child: Icon(icon, color: Colors.amber.shade900),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700)),
                  Text('$value', style: const TextStyle(fontFamily: 'Cairo', fontSize: 20, fontWeight: FontWeight.w900)),
                ],
              ),
            ],
          ),
        ),
      );
    }

    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 14,
      mainAxisSpacing: 14,
      children: [
        card('عدد المنتجات الكلي', totalProducts, Icons.inventory_2_rounded),
        card('عدد الطلبات', totalOrders, Icons.shopping_bag_rounded),
      ],
    );
  }
}

class _OrdersSection extends StatefulWidget {
  final AdminDashboardProvider admin;
  const _OrdersSection({required this.admin});

  @override
  State<_OrdersSection> createState() => _OrdersSectionState();
}

class _OrdersSectionState extends State<_OrdersSection> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final admin = widget.admin;
    final rows = admin.orders.where((d) {
      if (_q.trim().isEmpty) return true;
      final m = d.data();
      final address = (m['address'] is Map) ? Map<String, dynamic>.from(m['address']) : <String, dynamic>{};
      final text =
          '${m['orderNo'] ?? ''} ${m['status'] ?? ''} ${m['paymentMethod'] ?? ''} ${m['whatsappNumber'] ?? ''} ${address['fullName'] ?? ''} ${address['phone'] ?? ''} ${address['governorate'] ?? ''} ${address['area'] ?? ''}'
              .toLowerCase();
      return text.contains(_q.toLowerCase());
    }).toList();

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'بحث بالطلب / الاسم / الهاتف / الحالة',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (v) => setState(() => _q = v),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton.icon(
              onPressed: () => admin.loadOrders(),
              icon: const Icon(Icons.refresh),
              label: const Text('تحديث'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Expanded(
          child: rows.isEmpty
              ? const Center(
                  child: Text(
                    'لا توجد طلبات حالياً',
                    style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
                  ),
                )
              : ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (_, i) {
                    final d = rows[i];
                    final m = d.data();
                    final address = (m['address'] is Map)
                        ? Map<String, dynamic>.from(m['address'])
                        : <String, dynamic>{};
                    final items = (m['items'] as List?) ?? const [];
                    final status = (m['status'] ?? 'pending').toString();
                    final orderNo = (m['orderNo'] ?? d.id).toString();
                    final payment = (m['paymentMethod'] ?? '').toString();
                    final subTotal = (m['subTotalAmount'] ?? m['totalAmount'] ?? 0).toString();
                    final shipping = (m['shippingFeeIqd'] ?? 0).toString();
                    final total = (m['totalAmount'] ?? 0).toString();
                    final count = (m['itemsCount'] ?? items.length).toString();
                    final wa = (m['whatsappNumber'] ?? '').toString();
                    final color = status == 'completed'
                        ? Colors.green
                        : status == 'cancelled'
                            ? Colors.red
                            : Colors.orange;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ExpansionTile(
                        tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                        title: Text(
                          'طلب: $orderNo',
                          style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900),
                        ),
                        subtitle: Text(
                          'الحالة: $status | الدفع: ${payment == 'cod' ? 'عند الاستلام' : payment}',
                          style: TextStyle(color: color, fontWeight: FontWeight.w700),
                        ),
                        childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                        children: [
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text('عدد المواد: $count | فرعي: $subTotal | توصيل: $shipping | الإجمالي: $total IQD'),
                          ),
                          const SizedBox(height: 6),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text('واتساب ثابت: $wa'),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.black12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('الاسم: ${address['fullName'] ?? '-'}'),
                                Text('الهاتف: ${address['phone'] ?? '-'}'),
                                Text('المحافظة: ${address['governorate'] ?? '-'}'),
                                Text('المنطقة: ${address['area'] ?? '-'}'),
                                Text('الشارع: ${address['street'] ?? '-'}'),
                                Text('أقرب نقطة: ${address['nearestPoint'] ?? '-'}'),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: const Text(
                              'المواد:',
                              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900),
                            ),
                          ),
                          const SizedBox(height: 4),
                          ...items.map((it) {
                            final item = (it is Map)
                                ? Map<String, dynamic>.from(it)
                                : <String, dynamic>{};
                            return ListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              title: Text((item['productName'] ?? '-').toString()),
                              subtitle: Text(
                                'الكمية: ${item['quantity'] ?? 0} | السعر: ${item['price'] ?? 0} IQD',
                              ),
                            );
                          }).toList(),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => admin.updateOrderStatus(
                                    orderId: d.id,
                                    status: 'cancelled',
                                  ),
                                  child: const Text('إلغاء الطلب'),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () => admin.updateOrderStatus(
                                    orderId: d.id,
                                    status: 'completed',
                                  ),
                                  child: const Text('تم التسليم'),
                                ),
                              ),
                            ],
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

class _SettingsSection extends StatefulWidget {
  final AdminDashboardProvider admin;
  const _SettingsSection({required this.admin});

  @override
  State<_SettingsSection> createState() => _SettingsSectionState();
}

class _SettingsSectionState extends State<_SettingsSection> {
  late final TextEditingController _shippingCtrl;

  @override
  void initState() {
    super.initState();
    _shippingCtrl = TextEditingController(
      text: widget.admin.shippingFeeIqd.toString(),
    );
  }

  @override
  void didUpdateWidget(covariant _SettingsSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.admin.shippingFeeIqd != widget.admin.shippingFeeIqd) {
      _shippingCtrl.text = widget.admin.shippingFeeIqd.toString();
    }
  }

  @override
  void dispose() {
    _shippingCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final admin = widget.admin;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'الإعدادات العامة',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900, fontSize: 18),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'عمولة التوصيل (IQD)',
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: 260,
                  child: TextField(
                    controller: _shippingCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'مثال: 5000',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () async {
                        final fee = int.tryParse(_shippingCtrl.text.trim());
                        if (fee == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('يرجى إدخال رقم صحيح')),
                          );
                          return;
                        }
                        await admin.saveStoreSettings(shippingFee: fee);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تم حفظ الإعدادات')),
                          );
                        }
                      },
                      icon: const Icon(Icons.save),
                      label: const Text('حفظ'),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      onPressed: () async {
                        await admin.loadStoreSettings();
                        if (mounted) {
                          _shippingCtrl.text = admin.shippingFeeIqd.toString();
                        }
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('تحديث'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'القيمة الحالية: ${admin.shippingFeeIqd} IQD',
                  style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _BannersSection extends StatelessWidget {
  final AdminDashboardProvider admin;
  const _BannersSection({required this.admin});

  @override
  Widget build(BuildContext context) {
    final indexCtrl = TextEditingController();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(
              width: 150,
              child: TextField(
                controller: indexCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Index'),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () async {
                await admin.createBanner(index: int.tryParse(indexCtrl.text) ?? 1);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تمت إضافة البانر')));
                }
              },
              child: const Text('رفع بانر'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Expanded(
          child: ListView.builder(
            itemCount: admin.banners.length,
            itemBuilder: (_, i) {
              final d = admin.banners[i];
              return Card(
                child: ListTile(
                  title: Text('Banner Index: ${d.data()['Index'] ?? '-'}'),
                  subtitle: Text((d.data()['imageUrl'] ?? '').toString()),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_forever, color: Colors.red),
                    onPressed: () async {
                      final ok = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text('تأكيد الحذف'),
                              content: const Text('هل تريد حذف هذا البانر؟'),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('إلغاء')),
                                ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('حذف')),
                              ],
                            ),
                          ) ??
                          false;
                      if (!ok) return;
                      await admin.deleteBanner(d.id);
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CarTradeBannersSection extends StatelessWidget {
  final AdminDashboardProvider admin;
  const _CarTradeBannersSection({required this.admin});

  @override
  Widget build(BuildContext context) {
    final indexCtrl = TextEditingController();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(
              width: 150,
              child: TextField(
                controller: indexCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Index'),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () async {
                await admin.createCarTradeBanner(index: int.tryParse(indexCtrl.text) ?? 1);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تمت إضافة بانر السيارات')),
                  );
                }
              },
              child: const Text('رفع بانر سيارات'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Expanded(
          child: ListView.builder(
            itemCount: admin.carTradeBanners.length,
            itemBuilder: (_, i) {
              final d = admin.carTradeBanners[i];
              return Card(
                child: ListTile(
                  title: Text('Car Banner Index: ${d.data()['Index'] ?? '-'}'),
                  subtitle: Text((d.data()['imageUrl'] ?? '').toString()),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_forever, color: Colors.red),
                    onPressed: () async {
                      final ok = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text('تأكيد الحذف'),
                              content: const Text('هل تريد حذف بانر السيارات هذا؟'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context, false),
                                  child: const Text('إلغاء'),
                                ),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text('حذف'),
                                ),
                              ],
                            ),
                          ) ??
                          false;
                      if (!ok) return;
                      await admin.deleteCarTradeBanner(d.id);
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _BrandsSection extends StatelessWidget {
  final AdminDashboardProvider admin;
  const _BrandsSection({required this.admin});

  @override
  Widget build(BuildContext context) {
    final ctrl = TextEditingController();
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(controller: ctrl, decoration: const InputDecoration(labelText: 'اسم البراند')),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () async {
                if (ctrl.text.trim().isEmpty) return;
                await admin.createBrand(ctrl.text.trim());
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تمت إضافة البراند')));
                }
                ctrl.clear();
              },
              child: const Text('إضافة'),
            )
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            itemCount: admin.brands.length,
            itemBuilder: (_, i) {
              final d = admin.brands[i];
              final logoPath = (d.data()['logoUrl'] ?? '').toString().trim();
              final logoPreview =
                  logoPath.isNotEmpty ? firebaseUploadPublicUrl(logoPath) : '';
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.white,
                    backgroundImage:
                        logoPreview.isNotEmpty ? NetworkImage(logoPreview) : null,
                    child: logoPreview.isEmpty
                        ? const Icon(Icons.business_center_outlined)
                        : null,
                  ),
                  title: Text((d.data()['name'] ?? '').toString()),
                  subtitle: Text(
                    logoPath.isNotEmpty
                        ? 'شعار مرفوع'
                        : 'لا يوجد شعار — اضغط أيقونة الصورة لإضافته',
                  ),
                  trailing: Wrap(
                    spacing: 8,
                    children: [
                      IconButton(
                        tooltip: logoPath.isEmpty
                            ? 'إضافة شعار البراند'
                            : 'تغيير شعار البراند',
                        icon: Icon(
                          logoPath.isEmpty
                              ? Icons.add_photo_alternate_outlined
                              : Icons.image_outlined,
                          color: Colors.blue,
                        ),
                        onPressed: () async {
                          final ok = await admin.replaceBrandLogo(d.id);
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                ok ? 'تم رفع شعار البراند' : 'لم يتم اختيار صورة',
                              ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        tooltip: 'حذف البراند',
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () => admin.deleteBrand(d.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        )
      ],
    );
  }
}

class _CategoriesSection extends StatelessWidget {
  final AdminDashboardProvider admin;
  const _CategoriesSection({required this.admin});

  @override
  Widget build(BuildContext context) {
    final ctrl = TextEditingController();
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: TextField(controller: ctrl, decoration: const InputDecoration(labelText: 'اسم الفئة'))),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () async {
                if (ctrl.text.trim().isEmpty) return;
                final ok = await admin.createCategory(ctrl.text.trim());
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(ok
                          ? 'تمت إضافة الفئة مع الصورة'
                          : 'يجب اختيار صورة للفئة قبل الإضافة'),
                    ),
                  );
                }
                ctrl.clear();
              },
              child: const Text('إضافة'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            itemCount: admin.categories.length,
            itemBuilder: (_, i) {
              final d = admin.categories[i];
              final nameCtrl = TextEditingController(text: (d.data()['name'] ?? '').toString());
              final imagePath = (d.data()['imageUrl'] ?? '').toString().trim();
              final imagePreview = imagePath.isNotEmpty
                  ? firebaseUploadPublicUrl(imagePath)
                  : '';
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.white,
                    backgroundImage:
                        imagePreview.isNotEmpty ? NetworkImage(imagePreview) : null,
                    child: imagePreview.isEmpty
                        ? const Icon(Icons.image_outlined)
                        : null,
                  ),
                  title: TextField(controller: nameCtrl),
                  subtitle: Text(
                    imagePath.isNotEmpty ? 'صورة مرفوعة' : 'لا توجد صورة — اضغط أيقونة الصورة لإضافتها',
                  ),
                  trailing: Wrap(
                    spacing: 8,
                    children: [
                      IconButton(
                        tooltip: imagePath.isEmpty
                            ? 'إضافة صورة للفئة'
                            : 'تغيير صورة الفئة',
                        icon: Icon(
                          imagePath.isEmpty
                              ? Icons.add_photo_alternate_outlined
                              : Icons.image_outlined,
                          color: Colors.blue,
                        ),
                        onPressed: () async {
                          final ok = await admin.replaceCategoryImage(d.id);
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                ok
                                    ? 'تم رفع صورة الفئة'
                                    : 'لم يتم اختيار صورة',
                              ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        tooltip: 'حفظ اسم الفئة',
                        icon: const Icon(Icons.save, color: Colors.green),
                        onPressed: () async {
                          await admin.updateCategory(d.id, nameCtrl.text.trim());
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تم حفظ اسم الفئة')),
                          );
                        },
                      ),
                      IconButton(
                        tooltip: 'حذف الفئة',
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => admin.deleteCategory(d.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        )
      ],
    );
  }
}


class _CarTypesSection extends StatefulWidget {
  final AdminDashboardProvider admin;
  const _CarTypesSection({required this.admin});

  @override
  State<_CarTypesSection> createState() => _CarTypesSectionState();
}

class _CarTypesSectionState extends State<_CarTypesSection> {
  String? selectedCarTypeId;
  String? selectedCarTypeName;
  String? _uploadingLogoTypeId;
  String? _uploadingModelImageId;
  final Set<String> _selectedModelIds = {};
  final TextEditingController _filterYearCtrl = TextEditingController();
  bool _deletingModels = false;

  @override
  void dispose() {
    _filterYearCtrl.dispose();
    super.dispose();
  }

  String _normYear(String value) {
    var y = value.trim();
    if (y.endsWith('.0')) {
      y = y.substring(0, y.length - 2);
    }
    return y;
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> _modelsForCarType(
    AdminDashboardProvider admin,
  ) {
    return admin.carModels.where((d) {
      if (selectedCarTypeId == null) return true;
      return (d.data()['carTypeId'] ?? '').toString() == selectedCarTypeId;
    }).toList();
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> _filteredModels(
    AdminDashboardProvider admin,
  ) {
    final yearF = _normYear(_filterYearCtrl.text);
    final models = _modelsForCarType(admin);
    if (yearF.isEmpty) return models;
    return models.where((d) {
      final y = _normYear((d.data()['year'] ?? '').toString());
      return y == yearF;
    }).toList();
  }

  void _clearModelSelection() {
    _selectedModelIds.clear();
  }

  void _toggleSelectAllModels(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> rows,
    bool? value,
  ) {
    setState(() {
      if (value == true) {
        _selectedModelIds.addAll(rows.map((d) => d.id));
      } else {
        _selectedModelIds.removeAll(rows.map((d) => d.id));
      }
    });
  }

  void _selectByYearFilter(AdminDashboardProvider admin) {
    final yearF = _normYear(_filterYearCtrl.text);
    if (yearF.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل سنة في فلتر السنة أولاً')),
      );
      return;
    }
    final matches = _modelsForCarType(admin).where((d) {
      final y = _normYear((d.data()['year'] ?? '').toString());
      return y == yearF;
    });
    setState(() {
      _selectedModelIds.addAll(matches.map((d) => d.id));
    });
  }

  Future<bool> _confirmDelete(BuildContext context, String message) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('تأكيد الحذف'),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('إلغاء'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('حذف'),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _deleteModelIds(
    BuildContext context,
    AdminDashboardProvider admin,
    List<String> ids,
    String successLabel,
  ) async {
    if (ids.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لا يوجد عناصر للحذف')),
      );
      return;
    }
    final ok = await _confirmDelete(
      context,
      'هل تريد حذف $successLabel؟ (${ids.length} عنصر)',
    );
    if (!ok || !context.mounted) return;

    setState(() => _deletingModels = true);
    final deleted = await admin.deleteCarModelsByIds(ids);
    if (!context.mounted) return;
    setState(() {
      _deletingModels = false;
      _selectedModelIds.removeAll(ids);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم حذف $deleted موديل/سنة')),
    );
  }

  Future<void> _deleteSelected(BuildContext context, AdminDashboardProvider admin) {
    return _deleteModelIds(
      context,
      admin,
      _selectedModelIds.toList(),
      'المحدد',
    );
  }

  Future<void> _deleteByYearFilter(
    BuildContext context,
    AdminDashboardProvider admin,
  ) async {
    final yearF = _normYear(_filterYearCtrl.text);
    if (yearF.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل سنة في فلتر السنة')),
      );
      return;
    }
    final ids = _filteredModels(admin).map((d) => d.id).toList();
    return _deleteModelIds(context, admin, ids, 'سنة $yearF');
  }

  Future<void> _deleteAllVisible(
    BuildContext context,
    AdminDashboardProvider admin,
  ) async {
    final ids = _modelsForCarType(admin).map((d) => d.id).toList();
    final label = selectedCarTypeId == null
        ? 'كل الموديلات والسنوات'
        : 'كل موديلات ${selectedCarTypeName ?? ''}';
    return _deleteModelIds(context, admin, ids, label);
  }

  Widget _buildModelsToolbar(
    BuildContext context,
    AdminDashboardProvider admin,
    List<QueryDocumentSnapshot<Map<String, dynamic>>> rows,
  ) {
    final allSelected =
        rows.isNotEmpty && rows.every((d) => _selectedModelIds.contains(d.id));
    final someSelected = rows.any((d) => _selectedModelIds.contains(d.id));
    final yearF = _normYear(_filterYearCtrl.text);

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Checkbox(
                    value: allSelected
                        ? true
                        : (someSelected ? null : false),
                    tristate: true,
                    onChanged: _deletingModels
                        ? null
                        : (v) => _toggleSelectAllModels(rows, v),
                  ),
                  Text('تحديد الكل (${_selectedModelIds.length})'),
                ],
              ),
              SizedBox(
                width: 110,
                child: TextField(
                  controller: _filterYearCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'فلتر السنة',
                    isDense: true,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              OutlinedButton(
                onPressed: _deletingModels
                    ? null
                    : () => _selectByYearFilter(admin),
                child: const Text('تحديد حسب السنة'),
              ),
              OutlinedButton.icon(
                onPressed: _deletingModels || _selectedModelIds.isEmpty
                    ? null
                    : () => _deleteSelected(context, admin),
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                label: const Text('حذف المحدد'),
              ),
              OutlinedButton.icon(
                onPressed: _deletingModels || yearF.isEmpty
                    ? null
                    : () => _deleteByYearFilter(context, admin),
                icon: const Icon(Icons.filter_alt_off, color: Colors.red),
                label: Text('حذف سنة $yearF'),
              ),
              ElevatedButton.icon(
                onPressed: _deletingModels || rows.isEmpty
                    ? null
                    : () => _deleteAllVisible(context, admin),
                icon: const Icon(Icons.delete_forever),
                label: Text(
                  selectedCarTypeId == null
                      ? 'حذف كل السنوات'
                      : 'حذف كل السنوات للنوع',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade700,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          if (_deletingModels)
            const Padding(
              padding: EdgeInsets.only(top: 6),
              child: LinearProgressIndicator(),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final admin = widget.admin;
    final carTypeCtrl = TextEditingController();
    final modelCtrl = TextEditingController();
    final yearCtrl = TextEditingController();

    final types = admin.carTypes;
    final models = _filteredModels(admin);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: carTypeCtrl,
                decoration: const InputDecoration(labelText: 'إضافة نوع سيارة (مثال: هيونداي)'),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () async {
                if (carTypeCtrl.text.trim().isEmpty) return;
                final ok = await admin.createCarType(carTypeCtrl.text.trim());
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(ok
                        ? 'تمت إضافة نوع السيارة مع صورة'
                        : 'يجب اختيار صورة لنوع السيارة'),
                  ),
                );
                carTypeCtrl.clear();
              },
              child: const Text('إضافة نوع'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            SizedBox(
              width: 260,
              child: DropdownButtonFormField<String>(
                value: selectedCarTypeId,
                decoration: const InputDecoration(labelText: 'اختر نوع السيارة'),
                items: types
                    .map(
                      (d) => DropdownMenuItem<String>(
                        value: d.id,
                        child: Text((d.data()['name'] ?? '').toString()),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCarTypeId = value;
                    selectedCarTypeName = types
                        .firstWhere((e) => e.id == value)
                        .data()['name']
                        .toString();
                    _clearModelSelection();
                  });
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: modelCtrl,
                decoration: const InputDecoration(labelText: 'الموديل (مثال: Elantra)'),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 120,
              child: TextField(
                controller: yearCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'السنة'),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () async {
                if (selectedCarTypeId == null ||
                    selectedCarTypeName == null ||
                    modelCtrl.text.trim().isEmpty ||
                    yearCtrl.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('اختر نوع السيارة ثم أدخل الموديل والسنة')),
                  );
                  return;
                }
                await admin.createCarModel(
                  carTypeId: selectedCarTypeId!,
                  carTypeName: selectedCarTypeName!,
                  modelName: modelCtrl.text.trim(),
                  year: yearCtrl.text.trim(),
                );
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تمت إضافة موديل/سنة السيارة')),
                );
                modelCtrl.clear();
                yearCtrl.clear();
              },
              child: const Text('إضافة موديل/سنة'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Row(
            children: [
              Expanded(
                child: Card(
                  child: ListView.builder(
                    itemCount: types.length,
                    itemBuilder: (_, i) {
                      final d = types[i];
                      final name = (d.data()['name'] ?? '').toString();
                      final logoPath = (d.data()['logoUrl'] ?? '').toString().trim();
                      final logoPreview = logoPath.isNotEmpty
                          ? firebaseUploadPublicUrl(logoPath)
                          : '';
                      return ListTile(
                        selected: selectedCarTypeId == d.id,
                        leading: CircleAvatar(
                          backgroundImage: logoPreview.isNotEmpty
                              ? NetworkImage(logoPreview)
                              : null,
                          child: logoPreview.isEmpty
                              ? const Icon(Icons.directions_car)
                              : null,
                        ),
                        title: Text(name),
                        subtitle: Text(
                          logoPath.isNotEmpty
                              ? 'شعار الشركة مرفوع'
                              : 'لا يوجد شعار — اضغط أيقونة الصورة',
                        ),
                        onTap: () {
                          setState(() {
                            selectedCarTypeId = d.id;
                            selectedCarTypeName = name;
                            _clearModelSelection();
                          });
                        },
                        trailing: Wrap(
                          spacing: 4,
                          children: [
                            IconButton(
                              tooltip: logoPath.isEmpty
                                  ? 'إضافة شعار شركة السيارة'
                                  : 'تغيير شعار شركة السيارة',
                              icon: _uploadingLogoTypeId == d.id
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    )
                                  : Icon(
                                      logoPath.isEmpty
                                          ? Icons.add_photo_alternate_outlined
                                          : Icons.image_outlined,
                                      color: Colors.blue,
                                    ),
                              onPressed: _uploadingLogoTypeId != null
                                  ? null
                                  : () async {
                                      setState(() => _uploadingLogoTypeId = d.id);
                                      try {
                                        final ok = await admin.replaceCarTypeLogo(d.id);
                                        if (!context.mounted) return;
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              ok
                                                  ? 'تم رفع شعار شركة السيارة'
                                                  : 'لم يتم اختيار صورة',
                                            ),
                                          ),
                                        );
                                      } catch (e) {
                                        if (!context.mounted) return;
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              e is StateError
                                                  ? e.message
                                                  : 'تعذر رفع الصورة. جرّب صورة أصغر.',
                                            ),
                                          ),
                                        );
                                      } finally {
                                        if (mounted) {
                                          setState(() => _uploadingLogoTypeId = null);
                                        }
                                      }
                                    },
                            ),
                            IconButton(
                              tooltip: 'حذف نوع السيارة',
                              icon: const Icon(Icons.delete_outline, color: Colors.red),
                              onPressed: () => admin.deleteCarType(d.id),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildModelsToolbar(context, admin, models),
                      Expanded(
                        child: models.isEmpty
                            ? Center(
                                child: Text(
                                  _normYear(_filterYearCtrl.text).isEmpty
                                      ? 'لا توجد موديلات/سنوات'
                                      : 'لا توجد نتائج لهذه السنة',
                                ),
                              )
                            : ListView.builder(
                                itemCount: models.length,
                                itemBuilder: (_, i) {
                                  final d = models[i];
                                  final m = d.data();
                                  final checked =
                                      _selectedModelIds.contains(d.id);
                                  final imagePath =
                                      (m['imageUrl'] ?? m['coverImage'] ?? '')
                                          .toString()
                                          .trim();
                                  final imagePreview = imagePath.isNotEmpty
                                      ? firebaseUploadPublicUrl(imagePath)
                                      : '';
                                  return ListTile(
                                    leading: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Checkbox(
                                          value: checked,
                                          onChanged: _deletingModels
                                              ? null
                                              : (v) {
                                                  setState(() {
                                                    if (v == true) {
                                                      _selectedModelIds.add(d.id);
                                                    } else {
                                                      _selectedModelIds
                                                          .remove(d.id);
                                                    }
                                                  });
                                                },
                                        ),
                                        CircleAvatar(
                                          radius: 20,
                                          backgroundImage: imagePreview.isNotEmpty
                                              ? NetworkImage(imagePreview)
                                              : null,
                                          child: imagePreview.isEmpty
                                              ? const Icon(
                                                  Icons.directions_car_outlined,
                                                  size: 20,
                                                )
                                              : null,
                                        ),
                                      ],
                                    ),
                                    title: Text(
                                      '${m['modelName'] ?? ''} - ${m['year'] ?? ''}',
                                    ),
                                    subtitle: Text(
                                      imagePath.isNotEmpty
                                          ? '${m['carTypeName'] ?? ''} · صورة مرفوعة'
                                          : (m['carTypeName'] ?? '').toString(),
                                    ),
                                    trailing: Wrap(
                                      spacing: 4,
                                      children: [
                                        IconButton(
                                          tooltip: imagePath.isEmpty
                                              ? 'إضافة صورة للموديل'
                                              : 'تغيير صورة الموديل',
                                          icon: _uploadingModelImageId == d.id
                                              ? const SizedBox(
                                                  width: 22,
                                                  height: 22,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                  ),
                                                )
                                              : Icon(
                                                  imagePath.isEmpty
                                                      ? Icons
                                                          .add_photo_alternate_outlined
                                                      : Icons.image_outlined,
                                                  color: Colors.blue,
                                                ),
                                          onPressed:
                                              _uploadingModelImageId != null ||
                                                      _deletingModels
                                                  ? null
                                                  : () async {
                                                      setState(() =>
                                                          _uploadingModelImageId =
                                                              d.id);
                                                      try {
                                                        final ok = await admin
                                                            .replaceCarModelImage(
                                                                d.id);
                                                        if (!context.mounted) {
                                                          return;
                                                        }
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              ok
                                                                  ? 'تم رفع صورة الموديل'
                                                                  : 'لم يتم اختيار صورة',
                                                            ),
                                                          ),
                                                        );
                                                      } catch (e) {
                                                        if (!context.mounted) {
                                                          return;
                                                        }
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              e is StateError
                                                                  ? e.message
                                                                  : 'تعذر رفع الصورة. جرّب صورة أصغر.',
                                                            ),
                                                          ),
                                                        );
                                                      } finally {
                                                        if (mounted) {
                                                          setState(() =>
                                                              _uploadingModelImageId =
                                                                  null);
                                                        }
                                                      }
                                                    },
                                        ),
                                        IconButton(
                                          tooltip: 'حذف الموديل',
                                          icon: const Icon(
                                            Icons.delete_forever,
                                            color: Colors.red,
                                          ),
                                          onPressed: _deletingModels
                                              ? null
                                              : () => _deleteModelIds(
                                                    context,
                                                    admin,
                                                    [d.id],
                                                    'هذا الموديل',
                                                  ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionsSection extends StatelessWidget {
  final AdminDashboardProvider admin;
  const _SectionsSection({required this.admin});

  @override
  Widget build(BuildContext context) {
    final ctrl = TextEditingController();
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: TextField(controller: ctrl, decoration: const InputDecoration(labelText: 'اسم القسم المخصص'))),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () async {
                if (ctrl.text.trim().isEmpty) return;
                await admin.createSection(ctrl.text.trim());
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم إنشاء القسم')));
                }
                ctrl.clear();
              },
              child: const Text('إنشاء قسم'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            itemCount: admin.sections.length,
            itemBuilder: (_, i) => Card(
              child: ListTile(
                title: Text((admin.sections[i].data()['name'] ?? '').toString()),
                subtitle: Text('ID: ${admin.sections[i].id}'),
              ),
            ),
          ),
        )
      ],
    );
  }
}
enum _WorkshopViewMode { pending, approved, rejected }

class _WorkshopsSection extends StatefulWidget {
  final AdminDashboardProvider admin;
  final _WorkshopViewMode mode;
  const _WorkshopsSection({required this.admin, required this.mode});

  static const List<String> _governorates = <String>[
    'بغداد',
    'البصرة',
    'نينوى',
    'أربيل',
    'السليمانية',
    'دهوك',
    'كركوك',
    'صلاح الدين',
    'ديالى',
    'الأنبار',
    'بابل',
    'كربلاء',
    'النجف',
    'القادسية',
    'المثنى',
    'ذي قار',
    'ميسان',
    'واسط',
  ];

  @override
  State<_WorkshopsSection> createState() => _WorkshopsSectionState();
}

class _WorkshopsSectionState extends State<_WorkshopsSection> {
  static const int _pendingPageSize = 50;
  int _pendingCurrentPage = 0;
  static const List<String> _governorates = _WorkshopsSection._governorates;
  _WorkshopViewMode _embeddedMode = _WorkshopViewMode.pending;

  @override
  Widget build(BuildContext context) {
    final admin = widget.admin;
    final mode = widget.mode == _WorkshopViewMode.pending ? _embeddedMode : widget.mode;
    final govItems = <DropdownMenuItem<String?>>[
      const DropdownMenuItem<String?>(
        value: null,
        child: Text('كل المحافظات'),
      ),
      ..._governorates.map((g) {
        return DropdownMenuItem<String?>(
          value: g,
          child: Text(g),
        );
      }),
    ];

    final String sectionTitle = switch (mode) {
      _WorkshopViewMode.pending => 'الورش',
      _WorkshopViewMode.approved => 'ورش موافق عليها',
      _WorkshopViewMode.rejected => 'ورش مرفوضة',
    };
    final rows = switch (mode) {
      _WorkshopViewMode.pending => admin.filteredWorkshopPosts,
      _WorkshopViewMode.approved => admin.filteredApprovedWorkshopPosts,
      _WorkshopViewMode.rejected => admin.filteredRejectedWorkshopPosts,
    };
    final isPendingMode = mode == _WorkshopViewMode.pending;
    final totalPendingPages =
        isPendingMode ? (rows.length / _pendingPageSize).ceil() : 1;
    final safeTotalPendingPages = totalPendingPages <= 0 ? 1 : totalPendingPages;
    if (isPendingMode && _pendingCurrentPage > safeTotalPendingPages - 1) {
      _pendingCurrentPage = safeTotalPendingPages - 1;
    }
    final pendingStart = isPendingMode ? _pendingCurrentPage * _pendingPageSize : 0;
    final pendingEnd = isPendingMode
        ? ((pendingStart + _pendingPageSize) > rows.length
            ? rows.length
            : (pendingStart + _pendingPageSize))
        : rows.length;
    final visibleRows = isPendingMode ? rows.sublist(pendingStart, pendingEnd) : rows;
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            sectionTitle,
            style: const TextStyle(fontFamily: 'Cairo', fontSize: 18, fontWeight: FontWeight.w900),
          ),
        ),
        const SizedBox(height: 8),
        if (widget.mode == _WorkshopViewMode.pending) ...[
          Row(
            children: [
              ChoiceChip(
                label: const Text('ورش جديدة'),
                selected: _embeddedMode == _WorkshopViewMode.pending,
                onSelected: (_) {
                  if (_embeddedMode == _WorkshopViewMode.pending) return;
                  setState(() {
                    _embeddedMode = _WorkshopViewMode.pending;
                    _pendingCurrentPage = 0;
                  });
                },
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('ورش موافق عليها'),
                selected: _embeddedMode == _WorkshopViewMode.approved,
                onSelected: (_) {
                  if (_embeddedMode == _WorkshopViewMode.approved) return;
                  setState(() {
                    _embeddedMode = _WorkshopViewMode.approved;
                    _pendingCurrentPage = 0;
                  });
                },
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('ورش مرفوضة'),
                selected: _embeddedMode == _WorkshopViewMode.rejected,
                onSelected: (_) {
                  if (_embeddedMode == _WorkshopViewMode.rejected) return;
                  setState(() {
                    _embeddedMode = _WorkshopViewMode.rejected;
                    _pendingCurrentPage = 0;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'بحث (العنوان / الوصف / اسم المستخدم)',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (value) {
                  admin.setWorkshopSearch(value);
                  if (isPendingMode && _pendingCurrentPage != 0) {
                    setState(() {
                      _pendingCurrentPage = 0;
                    });
                  }
                },
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 260,
              child: DropdownButtonFormField<String?>(
                initialValue: admin.workshopGovernorateFilter,
                items: govItems,
                decoration: const InputDecoration(
                  labelText: 'فلترة بالمحافظة',
                ),
                onChanged: (value) {
                  admin.setWorkshopGovernorateFilter(value);
                  if (isPendingMode && _pendingCurrentPage != 0) {
                    setState(() {
                      _pendingCurrentPage = 0;
                    });
                  }
                },
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () async {
                await admin.loadWorkshopDepartments();
                await admin.loadWorkshopPosts();
                if (isPendingMode && mounted) {
                  setState(() {
                    _pendingCurrentPage = 0;
                  });
                }
              },
              icon: const Icon(Icons.refresh),
              label: const Text('تحديث'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Expanded(
          child: rows.isEmpty
              ? const Center(
                  child: Text(
                    'لا توجد ورش مطابقة للفلاتر حالياً.',
                    style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700),
                  ),
                )
              : ListView.builder(
                  itemCount: visibleRows.length,
                  itemBuilder: (_, i) {
                    final d = visibleRows[i];
                    final m = d.data();
                    final titleCtrl =
                        TextEditingController(text: (m['Title'] ?? '').toString());
                    final descCtrl = TextEditingController(
                        text: (m['Description'] ?? '').toString());
                    final govCtrl = TextEditingController(
                        text: (m['Governorate'] ?? '').toString());
                    final phoneCtrl = TextEditingController(
                        text: (m['Phone_Contact'] ?? '').toString());
                    final addressCtrl = TextEditingController(
                        text: (m['Address_location'] ?? '').toString());
                    String selectedDepartmentId =
                        (m['DepartmentId'] ?? '').toString();
                    String selectedGovernorate = govCtrl.text.trim();
                    final status = (m['ActionBackOffice'] ?? 'pending').toString();
                    final blocked = m['IsBlockedByAdmin'] == true;
                    final ownerName = (m['UserName'] ?? m['StoreName'] ?? '-').toString();
                    final imgFromStore = m['StoreImgLogo'];
                    final imgFromUser = m['UserImg'];
                    String profileImage = '';
                    if (imgFromStore is Map) {
                      profileImage = (imgFromStore['filename'] ?? '').toString();
                    }
                    if (profileImage.isEmpty && imgFromUser is Map) {
                      profileImage = (imgFromUser['filename'] ?? '').toString();
                    }

                    Color statusColor;
                    switch (status) {
                      case 'accept':
                        statusColor = Colors.green;
                        break;
                      case 'reject':
                        statusColor = Colors.red;
                        break;
                      default:
                        statusColor = Colors.orange;
                    }

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'المالك: $ownerName',
                                    style: const TextStyle(
                                      fontFamily: 'Cairo',
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Text(
                                  blocked ? 'محظور' : status,
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    color: blocked ? Colors.red : statusColor,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                SizedBox(
                                  width: 72,
                                  height: 72,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: profileImage.isEmpty
                                        ? Container(
                                            color: Colors.white,
                                            child: const Icon(Icons.store_mall_directory_outlined),
                                          )
                                        : Image.network(
                                            firebaseUploadPublicUrl(profileImage),
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) => Container(
                                              color: Colors.white,
                                              child: const Icon(Icons.broken_image_outlined),
                                            ),
                                          ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                OutlinedButton.icon(
                                  onPressed: () async {
                                    await admin.uploadWorkshopProfileImage(d.id);
                                  },
                                  icon: const Icon(Icons.upload_outlined),
                                  label: const Text('رفع صورة الورشة'),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: titleCtrl,
                                    decoration: const InputDecoration(labelText: 'اسم الورشة'),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: DropdownButtonFormField<String>(
                                    initialValue: _governorates.contains(selectedGovernorate)
                                        ? selectedGovernorate
                                        : null,
                                    items: _governorates
                                        .map((g) => DropdownMenuItem<String>(
                                              value: g,
                                              child: Text(g),
                                            ))
                                        .toList(),
                                    onChanged: (v) {
                                      selectedGovernorate = (v ?? '').trim();
                                      govCtrl.text = selectedGovernorate;
                                    },
                                    decoration: const InputDecoration(labelText: 'المحافظة'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: descCtrl,
                              maxLines: 2,
                              decoration: const InputDecoration(labelText: 'الوصف'),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: DropdownButtonFormField<String>(
                                    initialValue: admin.workshopDepartments.any(
                                            (wd) =>
                                                (wd.data()['Department'] ?? '')
                                                    .toString() ==
                                                selectedDepartmentId)
                                        ? selectedDepartmentId
                                        : null,
                                    items: admin.workshopDepartments.map((wd) {
                                      final md = wd.data();
                                      final depId =
                                          (md['Department'] ?? '').toString();
                                      final depAr = (md['DepartmentAr'] ?? depId)
                                          .toString();
                                      return DropdownMenuItem<String>(
                                        value: depId,
                                        child: Text(depAr),
                                      );
                                    }).toList(),
                                    onChanged: (v) {
                                      selectedDepartmentId = (v ?? '').trim();
                                    },
                                    decoration:
                                        const InputDecoration(labelText: 'القسم'),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: phoneCtrl,
                                    decoration: const InputDecoration(labelText: 'رقم التواصل'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: addressCtrl,
                              decoration: const InputDecoration(labelText: 'العنوان'),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                ElevatedButton.icon(
                                  onPressed: () async {
                                    await admin.updateWorkshopInfo(
                                      id: d.id,
                                      title: titleCtrl.text,
                                      description: descCtrl.text,
                                      departmentId: selectedDepartmentId,
                                      governorate: govCtrl.text,
                                      phone: phoneCtrl.text,
                                      address: addressCtrl.text,
                                    );
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('تم حفظ تعديلات الورشة')),
                                      );
                                    }
                                  },
                                  icon: const Icon(Icons.save),
                                  label: const Text('حفظ التعديل'),
                                ),
                                if (mode != _WorkshopViewMode.approved)
                                  ElevatedButton.icon(
                                    onPressed: () async {
                                      await admin.updateWorkshopModeration(
                                        id: d.id,
                                        action: 'accept',
                                        message: 'تمت الموافقة على الورشة',
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.green.shade700),
                                    icon: const Icon(Icons.check_circle_outline),
                                    label: const Text('موافقة'),
                                  ),
                                if (mode != _WorkshopViewMode.rejected)
                                  ElevatedButton.icon(
                                    onPressed: () async {
                                      await admin.updateWorkshopModeration(
                                        id: d.id,
                                        action: 'reject',
                                        message: 'تم رفض الورشة من الإدارة',
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red.shade700),
                                    icon: const Icon(Icons.cancel_outlined),
                                    label: const Text('رفض'),
                                  ),
                                OutlinedButton.icon(
                                  onPressed: () async {
                                    await admin.blockWorkshop(id: d.id);
                                  },
                                  icon: const Icon(Icons.block),
                                  label: const Text('حظر الورشة'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
        if (isPendingMode && rows.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 6,
            runSpacing: 6,
            children: List<Widget>.generate(safeTotalPendingPages, (idx) {
              final pageNumber = idx + 1;
              final isCurrent = idx == _pendingCurrentPage;
              return InkWell(
                onTap: () {
                  if (idx == _pendingCurrentPage) return;
                  setState(() {
                    _pendingCurrentPage = idx;
                  });
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isCurrent ? Colors.indigo : Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.indigo.withValues(alpha: 0.5)),
                  ),
                  child: Text(
                    '$pageNumber',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w800,
                      color: isCurrent ? Colors.white : Colors.indigo,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _StartupHubSection extends StatefulWidget {
  final AdminDashboardProvider admin;
  const _StartupHubSection({required this.admin});

  @override
  State<_StartupHubSection> createState() => _StartupHubSectionState();
}

class _StartupHubSectionState extends State<_StartupHubSection> {
  late final Map<String, TextEditingController> _titles;
  late final Map<String, String> _bgPaths;

  @override
  void initState() {
    super.initState();
    _titles = {
      for (final id in AdminDashboardProvider.startupHubIds)
        id: TextEditingController(),
    };
    _bgPaths = {
      for (final id in AdminDashboardProvider.startupHubIds) id: '',
    };
    WidgetsBinding.instance.addPostFrameCallback((_) => _pullFromAdmin());
  }

  void _pullFromAdmin() {
    if (!mounted) return;
    for (final id in AdminDashboardProvider.startupHubIds) {
      final m = widget.admin.startupHubTiles[id];
      _titles[id]!.text = m?['title'] ?? '';
      _bgPaths[id] = m?['backgroundImageUrl'] ?? '';
    }
    setState(() {});
  }

  @override
  void dispose() {
    for (final c in _titles.values) {
      c.dispose();
    }
    super.dispose();
  }

  String _tileKindArabic(String id) {
    switch (id) {
      case 'spare':
        return 'قطع الغيار';
      case 'workshops':
        return 'الورش';
      case 'cars':
        return 'بيع وشراء السيارات';
      case 'ask':
        return 'اسأل جحا';
      default:
        return id;
    }
  }

  @override
  Widget build(BuildContext context) {
    final admin = widget.admin;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'الشاشة الرئيسية — المربعات الأربعة في التطبيق',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w800, fontSize: 16),
        ),
        const SizedBox(height: 6),
        const Text(
          'المسار في Firestore: app_config / startup_hub — tiles (عنوان وصورة المربع). عند رفع صورة يصبح المربع كاملاً صورة في التطبيق.',
          style: TextStyle(fontSize: 12, color: Colors.black54, fontFamily: 'Cairo'),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView(
            children: [
              for (final id in AdminDashboardProvider.startupHubIds)
                Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          '${_tileKindArabic(id)} — $id',
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _titles[id],
                          decoration: const InputDecoration(
                            labelText: 'العنوان الظاهر في التطبيق',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'صورة المربع كاملاً في التطبيق (بدون صورة يظهر التصميم الافتراضي)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 148,
                              height: 148,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.18),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: (_bgPaths[id] ?? '').isNotEmpty
                                    ? Image.network(
                                        firebaseUploadPublicUrl(_bgPaths[id]!),
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            const ColoredBox(
                                          color: Color(0xFFE0E0E0),
                                          child: Icon(Icons.broken_image),
                                        ),
                                      )
                                    : const ColoredBox(
                                        color: Color(0xFFE8E8E8),
                                        child: Center(
                                          child: Text(
                                            'بدون صورة',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontFamily: 'Cairo',
                                            ),
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  ElevatedButton.icon(
                                    icon: const Icon(Icons.photo_library_outlined),
                                    label: const Text(
                                      'رفع صورة المربع',
                                      style: TextStyle(fontFamily: 'Cairo'),
                                    ),
                                    onPressed: () async {
                                      final path =
                                          await admin.pickAndUploadStartupHubBackground();
                                      if (!context.mounted || path == null) {
                                        return;
                                      }
                                      setState(() => _bgPaths[id] = path);
                                      if (context.mounted) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'تم الرفع — اضغط «حفظ هذه البطاقة» لتثبيت صورة المربع في التطبيق.',
                                              style: TextStyle(fontFamily: 'Cairo'),
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                  OutlinedButton.icon(
                                    icon: const Icon(Icons.clear),
                                    label: const Text(
                                      'إزالة صورة المربع',
                                      style: TextStyle(fontFamily: 'Cairo'),
                                    ),
                                    onPressed: () => setState(() => _bgPaths[id] = ''),
                                  ),
                                  FilledButton.icon(
                                    icon: const Icon(Icons.save),
                                    label: const Text(
                                      'حفظ هذه البطاقة',
                                      style: TextStyle(fontFamily: 'Cairo'),
                                    ),
                                    onPressed: () async {
                                      await admin.saveStartupHubTile(
                                        id: id,
                                        title: _titles[id]!.text,
                                        backgroundImageUrl: _bgPaths[id] ?? '',
                                      );
                                      if (context.mounted) {
                                        _pullFromAdmin();
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'تم الحفظ: ${_tileKindArabic(id)}',
                                              style: const TextStyle(
                                                  fontFamily: 'Cairo'),
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
