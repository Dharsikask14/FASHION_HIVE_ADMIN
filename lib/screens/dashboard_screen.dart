import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../models/models.dart';
import 'inventory_screen.dart';
import 'offers_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  final void Function(int)? onNavigate;
  const DashboardScreen({super.key, this.onNavigate});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const FashionHiveAppBar(
        title: 'Dashboard',
      ),
      body: RefreshIndicator(
        color: AppColors.accent,
        backgroundColor: AppColors.surface,
        onRefresh: () async => await Future.delayed(const Duration(seconds: 1)),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting
              _buildGreeting(),
              const SizedBox(height: 20),
              // AI Summary Banner
              _buildAISummary(),
              const SizedBox(height: 20),
              // Stat Cards
              _buildStatCards(),
              const SizedBox(height: 24),
              // Combined Actions & Modules
              const SectionHeader(
                  title: 'Actions & Modules',
                  icon: Icons.dashboard_customize_outlined,
                  iconColor: Color(0xFF2E5B8A)),
              const SizedBox(height: 12),
              _buildActionsModulesGrid(),
              const SizedBox(height: 24),
              // Recent Orders
              SectionHeader(
                  title: 'Recent Orders',
                  icon: Icons.receipt_long_outlined,
                  iconColor: Color(0xFF2A8F8F)),
              const SizedBox(height: 12),
              _buildRecentOrders(),
              const SizedBox(height: 24),
              // Low Stock Alert
              const SectionHeader(
                  title: 'Low Stock Alert',
                  icon: Icons.warning_amber_outlined,
                  iconColor: Color(0xFFBF7E20)),
              const SizedBox(height: 12),
              _buildLowStockItems(),
              const SizedBox(height: 24),
              // Top Products
              const SectionHeader(
                  title: 'Top Selling Products',
                  icon: Icons.trending_up,
                  iconColor: Color(0xFF2A8F8F)),
              const SizedBox(height: 12),
              _buildTopProducts(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGreeting() {
    return FadeTransition(
      opacity: _animController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Good Morning, Admin',
            style: GoogleFonts.dmSans(
              color: AppColors.primaryDark,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Here\'s what\'s happening today',
            style: TextStyle(color: AppColors.textMuted, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildAISummary() {
    final insights = [
      {
        'icon': Icons.trending_up,
        'color': AppColors.success,
        'text': 'Revenue ₹82,600 this month — up 15% vs last month (₹4,19,652)'
      },
      {
        'icon': Icons.inventory_2_outlined,
        'color': AppColors.warning,
        'text': 'Silk Saree & Jeans demand rising — 3 SKUs below reorder level'
      },
      {
        'icon': Icons.people_alt_outlined,
        'color': AppColors.accent,
        'text':
            '92 new customers this week · 3 high-value customers need follow-up'
      },
      {
        'icon': Icons.star_outline,
        'color': AppColors.secondary,
        'text': 'Top product: Kanjivaram Silk — 4.8★ · 210 orders this month'
      },
    ];

    return AnimatedBuilder(
      animation: _animController,
      builder: (_, child) => Opacity(
        opacity: _animController.value.clamp(0.0, 1.0),
        child: child,
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [Color(0xFF1C3F66), Color(0xFF2E5B8A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.accent.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
                color: AppColors.primary.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              AnimatedBuilder(
                animation: _animController,
                builder: (_, child) => Transform.rotate(
                    angle: _animController.value * 0.5, child: child),
                child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        gradient: AppColors.accentGradient,
                        borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.auto_awesome,
                        color: Colors.white, size: 20)),
              ),
              const SizedBox(width: 10),
              Text('AI Business Insights',
                  style: GoogleFonts.dmSans(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700)),
              const Spacer(),
              Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(10)),
                  child: Text('Live',
                      style: TextStyle(
                          color: AppColors.accentLight,
                          fontSize: 10,
                          fontWeight: FontWeight.w600))),
            ]),
            const SizedBox(height: 12),
            ...insights.map((ins) => Padding(
                  padding: const EdgeInsets.only(bottom: 9),
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                                color: (ins['color'] as Color).withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8)),
                            child: Icon(ins['icon'] as IconData,
                                color: ins['color'] as Color, size: 14)),
                        const SizedBox(width: 10),
                        Expanded(
                            child: Text(ins['text'] as String,
                                style: TextStyle(
                                    color: const Color(0xFFCCD8E8),
                                    fontSize: 12,
                                    height: 1.4))),
                      ]),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCards() {
    final stats = [
      {
        'title': 'Total Revenue This month',
        'value': '₹4,82,600',
        'icon': Icons.account_balance_wallet_outlined,
        'gradient': AppColors.accentGradient,
        'trend': '+15%',
        'positive': true,
      },
      {
        'title': 'Orders & Delivery',
        'value': '42 / 28',
        'icon': Icons.receipt_long_outlined,
        'gradient':
            LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF2E5B8A)]),
        'trend': '+8%',
        'positive': true,
      },
      {
        'title': 'Active Users . 92 new today',
        'value': '1,284',
        'icon': Icons.supervised_user_circle_outlined,
        'gradient':
            LinearGradient(colors: [Color(0xFF2A7A5A), Color(0xFF1D5940)]),
        'trend': '+3%',
        'positive': true,
      },
      {
        'title': 'Low Stock',
        'value': '3 items',
        'icon': Icons.production_quantity_limits,
        'gradient':
            LinearGradient(colors: [Color(0xFFBF7E20), Color(0xFF8B5E10)]),
        'trend': '-2',
        'positive': false,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.05,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: stats.length,
      itemBuilder: (context, i) {
        final s = stats[i];
        final delay = i * 0.1;
        return AnimatedBuilder(
          animation: _animController,
          builder: (_, child) {
            final t = (((_animController.value - delay) / (1 - delay))
                .clamp(0.0, 1.0));
            return Opacity(
              opacity: t,
              child: Transform.translate(
                offset: Offset(0, 20 * (1 - t)),
                child: child,
              ),
            );
          },
          child: StatCard(
            title: s['title'] as String,
            value: s['value'] as String,
            subtitle: s['sub'] as String?,
            icon: s['icon'] as IconData,
            gradient: s['gradient'] as LinearGradient,
            trend: s['trend'] as String?,
            isPositive: s['positive'] as bool?,
          ),
        );
      },
    );
  }

  Widget _buildActionsModulesGrid() {
    final items = [
      {
        'label': 'Inventory',
        'icon': Icons.inventory_2_outlined,
        'color': 0xFF2A8F8F,
        'action': 'inventory'
      },
      {
        'label': 'Offers',
        'icon': Icons.local_offer_outlined,
        'color': 0xFFBF9430,
        'action': 'offers'
      },
      {
        'label': 'Reviews',
        'icon': Icons.star_outline,
        'color': 0xFF2E5B8A,
        'action': 'reviews'
      },
      {
        'label': 'Delivery',
        'icon': Icons.local_shipping_outlined,
        'color': 0xFF2A7A5A,
        'action': 'delivery'
      },
      {
        'label': 'Settings',
        'icon': Icons.settings_outlined,
        'color': 0xFF5A6B7D,
        'action': 'settings'
      },
      {
        'label': 'Gen Report',
        'icon': Icons.download_outlined,
        'color': 0xFFBF9430,
        'action': 'report'
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.0,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final m = items[i];
        final color = Color(m['color'] as int);
        return GestureDetector(
          onTap: () {
            final act = m['action'] as String;
            if (act == 'products') {
              // Navigate to products tab via bottom nav
              widget.onNavigate?.call(1);
            } else if (act == 'analytics') {
              widget.onNavigate?.call(4);
            } else if (act == 'inventory') {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const InventoryScreen()));
            } else if (act == 'offers') {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const OffersScreen()));
            } else if (act == 'settings') {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SettingsScreen()));
            } else if (act == 'reviews') {
              _showReviewsDialog();
            } else if (act == 'delivery') {
              _showDeliveryDialog();
            } else if (act == 'report') {
              _showReportDialog();
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(m['icon'] as IconData, color: color, size: 22),
                ),
                const SizedBox(height: 6),
                Text(
                  m['label'] as String,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: color, fontSize: 10, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showReviewsDialog() {
    final reviews = [
      {
        'name': 'Priya S.',
        'rating': 5,
        'text': 'Beautiful saree, excellent quality!',
        'product': 'Kanjivaram Silk'
      },
      {
        'name': 'Ananya R.',
        'rating': 4,
        'text': 'Good quality, fast delivery.',
        'product': 'Bridal Collection'
      },
      {
        'name': 'Meena D.',
        'rating': 5,
        'text': 'Loved it! Will buy again.',
        'product': 'Silk Dupatta'
      },
    ];
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                    color: AppColors.primaryDark, shape: BoxShape.circle),
                child: const Icon(Icons.star_outline,
                    color: Colors.white, size: 18)),
            const SizedBox(width: 10),
            Text('Customer Reviews',
                style: GoogleFonts.dmSans(
                    color: AppColors.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w700)),
            const Spacer(),
            Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.star, color: AppColors.secondary, size: 14),
                  const SizedBox(width: 4),
                  Text('4.8 avg',
                      style: TextStyle(
                          color: AppColors.secondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700)),
                ])),
          ]),
          const SizedBox(height: 16),
          ...reviews.map((r) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(12)),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        CircleAvatar(
                            radius: 14,
                            backgroundColor: AppColors.primaryLight,
                            child: Text((r['name'] as String)[0],
                                style: TextStyle(
                                    color: AppColors.primaryDark,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700))),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                              Text(r['name'] as String,
                                  style: TextStyle(
                                      color: AppColors.textPrimary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600)),
                              Text(r['product'] as String,
                                  style: TextStyle(
                                      color: AppColors.textMuted,
                                      fontSize: 10)),
                            ])),
                        Row(
                            children: List.generate(
                                r['rating'] as int,
                                (_) => Icon(Icons.star,
                                    color: AppColors.secondary, size: 12))),
                      ]),
                      const SizedBox(height: 6),
                      Text(r['text'] as String,
                          style: TextStyle(
                              color: AppColors.textSecondary, fontSize: 12)),
                    ]),
              )),
        ]),
      ),
    );
  }

  void _showDeliveryDialog() {
    final statusColors = <String, Color>{
      'Out for Delivery': AppColors.warning,
      'In Transit': AppColors.info,
      'Delivered': AppColors.success,
    };
    final orders = ['ORD-1042', 'ORD-1039', 'ORD-1035'];
    final customers = ['Priya S.', 'Ananya R.', 'Meena D.'];
    final statuses = ['Out for Delivery', 'In Transit', 'Delivered'];
    final etas = ['Today 4 PM', 'Tomorrow', 'Done'];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                    color: AppColors.primaryDark, shape: BoxShape.circle),
                child: const Icon(Icons.local_shipping_outlined,
                    color: Colors.white, size: 18)),
            const SizedBox(width: 10),
            Text('Delivery Tracker',
                style: GoogleFonts.dmSans(
                    color: AppColors.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: 16),
          ...List.generate(3, (i) {
            final sc = statusColors[statuses[i]] ?? AppColors.textMuted;
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: sc.withOpacity(0.3))),
              child: Row(children: [
                Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: sc.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10)),
                    child: Icon(Icons.delivery_dining, color: sc, size: 18)),
                const SizedBox(width: 10),
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(orders[i],
                          style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w600)),
                      Text(customers[i],
                          style: TextStyle(
                              color: AppColors.textMuted, fontSize: 11)),
                    ])),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text(statuses[i],
                      style: TextStyle(
                          color: sc,
                          fontSize: 11,
                          fontWeight: FontWeight.w600)),
                  Text('ETA: ${etas[i]}',
                      style:
                          TextStyle(color: AppColors.textMuted, fontSize: 10)),
                ]),
              ]),
            );
          }),
        ]),
      ),
    );
  }

  void _showReportDialog() {
    showDialog(
        context: context,
        builder: (_) => AlertDialog(
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              title: Row(children: [
                Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                        color: AppColors.primaryDark, shape: BoxShape.circle),
                    child: const Icon(Icons.download_outlined,
                        color: Colors.white, size: 18)),
                const SizedBox(width: 10),
                Flexible(
                    child: Text('Generate Report',
                        style: GoogleFonts.dmSans(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 15))),
              ]),
              content: Column(mainAxisSize: MainAxisSize.min, children: [
                ...[
                  ['Sales Summary', Icons.receipt_long_outlined],
                  ['Product Performance', Icons.inventory_outlined],
                  ['Customer Report', Icons.people_outline],
                  ['Inventory Report', Icons.warehouse_outlined],
                ].map((r) => ListTile(
                      leading: Icon(r[1] as IconData,
                          color: AppColors.accent, size: 20),
                      title: Text(r[0] as String,
                          style: TextStyle(
                              color: AppColors.textPrimary, fontSize: 13)),
                      trailing: const Icon(Icons.download,
                          color: AppColors.accent, size: 16),
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      onTap: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('\${r[0]} exported'),
                            backgroundColor: AppColors.success,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))));
                      },
                    )),
              ]),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Cancel',
                        style: TextStyle(color: AppColors.textMuted)))
              ],
            ));
  }

  Widget _buildRecentOrders() {
    final allOrders = DummyData.orders;
    final initial = allOrders.take(3).toList();
    final remaining = allOrders.skip(3).toList();
    bool showAll = false;

    return StatefulBuilder(
      builder: (context, setLocalState) {
        final visible = showAll ? allOrders.toList() : initial;
        return Column(
          children: [
            ...visible
                .map((o) => Container(
                      margin: EdgeInsets.only(bottom: 10),
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.accent.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(Icons.shopping_bag_outlined,
                                color: AppColors.accent, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(o.id,
                                    style: TextStyle(
                                        color: AppColors.textPrimary,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600)),
                                Text(o.customerName,
                                    style: TextStyle(
                                        color: AppColors.textMuted,
                                        fontSize: 12)),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('₹${o.total.toStringAsFixed(0)}',
                                  style: TextStyle(
                                      color: AppColors.textPrimary,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700)),
                              const SizedBox(height: 4),
                              StatusBadge(status: o.status),
                            ],
                          ),
                        ],
                      ),
                    ))
                .toList(),
            const SizedBox(height: 8),
            if (!showAll && remaining.isNotEmpty)
              GestureDetector(
                onTap: () => setLocalState(() => showAll = true),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(12),
                    border:
                        Border.all(color: AppColors.primary.withOpacity(0.3)),
                  ),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.expand_more,
                            color: AppColors.primary, size: 18),
                        const SizedBox(width: 6),
                        Text('Show ${remaining.length} more orders',
                            style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600)),
                      ]),
                ),
              ),
            if (showAll)
              GestureDetector(
                onTap: () => setLocalState(() => showAll = false),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.expand_less,
                            color: AppColors.textMuted, size: 18),
                        const SizedBox(width: 6),
                        Text('Show less',
                            style: TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 13,
                                fontWeight: FontWeight.w600)),
                      ]),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildLowStockItems() {
    final lowStock = DummyData.products.where((p) => p.stock < 10).toList();
    return Column(
      children: lowStock
          .map((p) => Container(
                margin: EdgeInsets.only(bottom: 10),
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.warning.withOpacity(0.4)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.warning.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.warning_amber_outlined,
                          color: AppColors.warning, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.name,
                              style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600)),
                          Text(p.category,
                              style: TextStyle(
                                  color: AppColors.textMuted, fontSize: 11)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${p.stock} left',
                          style: TextStyle(
                              color: AppColors.warning,
                              fontSize: 13,
                              fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.warning.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text('Restock',
                              style: TextStyle(
                                  color: AppColors.warning, fontSize: 10)),
                        ),
                      ],
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }

  Widget _buildTopProducts() {
    final top = DummyData.products.take(3).toList();
    return Column(
      children: List.generate(top.length, (i) {
        final p = top[i];
        return Container(
          margin: EdgeInsets.only(bottom: 10),
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.divider),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  gradient: i == 0
                      ? AppColors.goldGradient
                      : i == 1
                          ? LinearGradient(
                              colors: [Color(0xFFB0BEC5), Color(0xFF78909C)])
                          : LinearGradient(
                              colors: [Color(0xFFFF8C00), Color(0xFFE65100)]),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    '#${i + 1}',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.name,
                        style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w600)),
                    Row(
                      children: [
                        Icon(Icons.star, color: AppColors.accentGold, size: 12),
                        const SizedBox(width: 3),
                        Text('${p.rating} (${p.reviews})',
                            style: TextStyle(
                                color: AppColors.textMuted, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ),
              Text('₹${p.price.toStringAsFixed(0)}',
                  style: TextStyle(
                      color: AppColors.accent,
                      fontSize: 14,
                      fontWeight: FontWeight.w700)),
            ],
          ),
        );
      }),
    );
  }
}
