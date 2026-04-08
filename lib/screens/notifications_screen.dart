import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  final List<_Notif> _all = [
    _Notif('New Order Received', 'Order #ORD-1042 placed by Priya Sharma for ₹2,340', Icons.shopping_bag_outlined, AppColors.accent, '2 min ago', false),
    _Notif('Low Stock Alert', 'Silk Saree - Blue Zari has only 3 items left', Icons.inventory_2_outlined, AppColors.warning, '15 min ago', false),
    _Notif('Payment Received', '₹4,500 received for Order #ORD-1039', Icons.payments_outlined, AppColors.success, '1 hr ago', false),
    _Notif('Return Request', 'Ananya R. requested return for Kanjivaram Saree', Icons.assignment_return_outlined, AppColors.error, '2 hr ago', false),
    _Notif('Customer Review', 'New 5-star review on Bridal Silk Collection', Icons.star_outline, AppColors.secondary, '3 hr ago', true),
    _Notif('Delivery Update', 'Order #ORD-1035 delivered to Deepa M.', Icons.local_shipping_outlined, AppColors.accent, 'Yesterday', true),
    _Notif('Offer Expiring', 'Summer Sale offer expires in 2 days', Icons.local_offer_outlined, AppColors.warning, 'Yesterday', true),
    _Notif('New User Signup', 'Kavitha S. joined Siva Silks', Icons.person_add_outlined, AppColors.info, '2 days ago', true),
    _Notif('Stock Updated', 'Inventory updated for 12 products', Icons.inventory_outlined, AppColors.success, '2 days ago', true),
    _Notif('System Update', 'Admin panel updated to v1.0.1', Icons.system_update_outlined, AppColors.textSecondary, '3 days ago', true),
  ];

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  List<_Notif> get _unread => _all.where((n) => !n.read).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: Container(
          color: AppColors.primaryDark,
          child: SafeArea(
            bottom: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                    ),
                    Expanded(
                      child: Text('Notifications',
                        style: GoogleFonts.dmSans(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                    ),
                    TextButton(
                      onPressed: () => setState(() { for (final n in _all) { n.read = true; } }),
                      child: Text('Mark all read',
                        style: TextStyle(color: AppColors.accentLight, fontSize: 12)),
                    ),
                  ],
                ),
                TabBar(
                  controller: _tabCtrl,
                  indicatorColor: AppColors.accent,
                  indicatorWeight: 2,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white60,
                  labelStyle: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w600),
                  tabs: [
                    Tab(height: 38, text: 'All (${_all.length})'),
                    Tab(height: 38, text: 'Unread (${_unread.length})'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          _buildList(_all),
          _buildList(_unread),
        ],
      ),
    );
  }

  Widget _buildList(List<_Notif> notifs) {
    if (notifs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.notifications_off_outlined, color: AppColors.textMuted, size: 56),
            const SizedBox(height: 16),
            Text('All caught up!',
              style: GoogleFonts.dmSans(color: AppColors.textSecondary, fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text('No unread notifications', style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: notifs.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) => _buildCard(notifs[i]),
    );
  }

  Widget _buildCard(_Notif n) {
    return GestureDetector(
      onTap: () => setState(() => n.read = true),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: n.read ? AppColors.surface : AppColors.primaryLight.withOpacity(0.4),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: n.read ? AppColors.divider : AppColors.primary.withOpacity(0.3)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: n.color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(n.icon, color: n.color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(n.title,
                          style: GoogleFonts.dmSans(
                            color: AppColors.textPrimary, fontSize: 13,
                            fontWeight: n.read ? FontWeight.w500 : FontWeight.w700)),
                      ),
                      if (!n.read)
                        Container(
                          width: 8, height: 8,
                          decoration: BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(n.message,
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 12, height: 1.4)),
                  const SizedBox(height: 6),
                  Text(n.time,
                    style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Notif {
  final String title;
  final String message;
  final IconData icon;
  final Color color;
  final String time;
  bool read;
  _Notif(this.title, this.message, this.icon, this.color, this.time, this.read);
}
