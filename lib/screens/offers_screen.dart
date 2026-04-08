import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../models/models.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  final List<Coupon> _coupons = List.from(DummyData.coupons);

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: FashionHiveAppBar(
        title: 'Offers & Discounts',
        showBack: true,
        actions: [
          IconButton(
            onPressed: _showAddCouponSheet,
            icon: Icon(Icons.add_circle_outline, color: Colors.white, size: 26),
            tooltip: 'New Coupon',
          ),
        ],
      ),
      body: Column(
        children: [
          TabBar(
            controller: _tabCtrl,
            labelColor: AppColors.accent,
            unselectedLabelColor: AppColors.textMuted,
            labelStyle: GoogleFonts.dmSans(fontWeight: FontWeight.w600, fontSize: 13),
            indicatorColor: AppColors.accent,
            dividerColor: AppColors.divider,
            tabs: const [Tab(text: 'Coupons'), Tab(text: 'Flash Deals'), Tab(text: 'Seasonal')],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabCtrl,
              children: [
                _buildCouponList(),
                _buildFlashDeals(),
                _buildSeasonalSales(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCouponList() {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: _coupons.length,
      itemBuilder: (_, i) => _CouponCard(
        coupon: _coupons[i],
        onToggle: () => setState(() => _coupons[i].isActive = !_coupons[i].isActive),
        onDelete: () => setState(() => _coupons.removeAt(i)),
      ),
    );
  }

  Widget _buildFlashDeals() {
    final deals = [
      {'name': 'Flash Friday', 'discount': '40% OFF', 'category': 'All Dresses', 'duration': '6 hours', 'active': true},
      {'name': 'Midnight Sale', 'discount': '30% OFF', 'category': 'Jeans', 'duration': '4 hours', 'active': false},
      {'name': 'Weekend Special', 'discount': '25% OFF', 'category': 'Tops & Blouses', 'duration': '48 hours', 'active': true},
    ];

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: deals.length,
      itemBuilder: (_, i) {
        final d = deals[i];
        final isActive = d['active'] as bool;
        return Container(
          margin: EdgeInsets.only(bottom: 12),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: isActive
                ? LinearGradient(colors: [Color(0xFF1E1A3A), Color(0xFF2D1D4E)])
                : AppColors.cardGradient,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isActive ? AppColors.accent.withOpacity(0.4) : AppColors.divider,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: isActive ? AppColors.accentGradient : LinearGradient(colors: [Color(0xFF2A3050), Color(0xFF1E2840)]),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.flash_on, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(d['name'] as String, style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w700)),
                    Text('${d['category']} • ${d['duration']}', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                    const SizedBox(height: 4),
                    Text(d['discount'] as String, style: TextStyle(color: AppColors.accent, fontSize: 16, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
              Switch(value: isActive, onChanged: (_) { setState(() { (deals[i] as Map)['active'] = !isActive; }); }, activeColor: AppColors.accent),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSeasonalSales() {
    final seasons = [
      {'name': 'Summer Collection', 'discount': '20-35%', 'items': '48', 'status': 'Active', 'ends': 'Jun 30'},
      {'name': 'Monsoon Madness', 'discount': '15-25%', 'items': '32', 'status': 'Upcoming', 'ends': 'Jul 15'},
      {'name': 'Diwali Special', 'discount': '30-50%', 'items': '65', 'status': 'Scheduled', 'ends': 'Oct 20'},
    ];

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: seasons.length,
      itemBuilder: (_, i) {
        final s = seasons[i];
        return Container(
          margin: EdgeInsets.only(bottom: 12),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.divider),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: AppColors.goldGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.local_offer, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s['name']!, style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w700)),
                    Text('${s['items']} products • Ends ${s['ends']}', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                    const SizedBox(height: 4),
                    Text('${s['discount']} OFF', style: TextStyle(color: AppColors.accentGold, fontSize: 15, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                StatusBadge(status: s['status']!),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(s['status'] == 'Active' ? 'Sale deactivated' : 'Sale activated'),
                    backgroundColor: s['status'] == 'Active' ? AppColors.error : AppColors.success,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)))),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: s['status'] == 'Active' ? AppColors.error.withOpacity(0.12) : AppColors.success.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: s['status'] == 'Active' ? AppColors.error.withOpacity(0.4) : AppColors.success.withOpacity(0.4))),
                    child: Text(s['status'] == 'Active' ? 'Deactivate' : 'Activate',
                      style: TextStyle(
                        color: s['status'] == 'Active' ? AppColors.error : AppColors.success,
                        fontSize: 10, fontWeight: FontWeight.w600)),
                  ),
                ),
              ]),
            ],
          ),
        );
      },
    );
  }

  void _showAddCouponSheet() {
    final codeCtrl = TextEditingController();
    final discountCtrl = TextEditingController();
    final minCtrl = TextEditingController();
    String type = 'percentage';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 24, right: 24, top: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Create Coupon', style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.w700)),
                const SizedBox(height: 20),
                TextFormField(controller: codeCtrl, style: TextStyle(color: AppColors.textPrimary), decoration: InputDecoration(labelText: 'Coupon Code', hintText: 'e.g. HIVE20')),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: TextFormField(controller: discountCtrl, keyboardType: TextInputType.number, style: TextStyle(color: AppColors.textPrimary), decoration: InputDecoration(labelText: 'Discount Value'))),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.cardLight, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.divider)),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: type,
                            dropdownColor: AppColors.surface,
                            style: TextStyle(color: AppColors.textPrimary, fontSize: 14),
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(value: 'percentage', child: Text('Percentage')),
                              DropdownMenuItem(value: 'flat', child: Text('Flat (₹)')),
                            ],
                            onChanged: (v) => setModalState(() => type = v!),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(controller: minCtrl, keyboardType: TextInputType.number, style: TextStyle(color: AppColors.textPrimary), decoration: InputDecoration(labelText: 'Minimum Order Value (₹)')),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: GradientButton(
                    label: 'Create Coupon',
                    icon: Icons.add,
                    onTap: () {
                      final newCoupon = Coupon(
                        id: 'C00${_coupons.length + 1}',
                        code: codeCtrl.text.toUpperCase(),
                        type: type,
                        discount: double.tryParse(discountCtrl.text) ?? 10,
                        minOrderValue: double.tryParse(minCtrl.text) ?? 0,
                        expiryDate: DateTime.now().add(const Duration(days: 30)),
                        isActive: true,
                        usageCount: 0,
                        maxUsage: 100,
                      );
                      setState(() => _coupons.add(newCoupon));
                      Navigator.pop(ctx);
                    },
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CouponCard extends StatelessWidget {
  final Coupon coupon;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const _CouponCard({required this.coupon, required this.onToggle, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final isExpired = coupon.expiryDate.isBefore(DateTime.now());
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isExpired ? AppColors.error.withOpacity(0.4) : AppColors.divider),
      ),
      child: Column(
        children: [
          // Dashed top
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: coupon.isActive && !isExpired ? AppColors.accentGradient : LinearGradient(colors: [Color(0xFF3A3A5C), Color(0xFF2A2A4C)]),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    coupon.code,
                    style: GoogleFonts.dmSans(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 1.5),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        coupon.type == 'percentage' ? '${coupon.discount.toInt()}% OFF' : '₹${coupon.discount.toInt()} OFF',
                        style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      Text('Min order: ₹${coupon.minOrderValue.toInt()}', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                    ],
                  ),
                ),
                Switch(value: coupon.isActive && !isExpired, onChanged: (_) => onToggle(), activeColor: AppColors.success),
              ],
            ),
          ),
          Container(
            height: 1,
            margin: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.divider, width: 1, style: BorderStyle.solid),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Icon(Icons.calendar_today_outlined, color: AppColors.textMuted, size: 12),
                const SizedBox(width: 4),
                Text(
                  'Expires: ${DateFormat('dd MMM yyyy').format(coupon.expiryDate)}',
                  style: TextStyle(
                    color: isExpired ? AppColors.error : AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
                const Spacer(),
                Text('${coupon.usageCount}/${coupon.maxUsage} used', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: onDelete,
                  child: Icon(Icons.delete_outline, color: AppColors.error, size: 18),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}

// ─── FLASH DEALS WIDGET (stateful for toggle) ─────────────────────────────────
class _FlashDealsWidget extends StatefulWidget {
  final VoidCallback onAddDeal;
  const _FlashDealsWidget({required this.onAddDeal});
  @override
  State<_FlashDealsWidget> createState() => _FlashDealsWidgetState();
}

class _FlashDealsWidgetState extends State<_FlashDealsWidget> {
  final List<Map<String, dynamic>> _deals = [
    {'name': 'Flash Friday', 'discount': '40% OFF', 'category': 'All Dresses', 'duration': '6 hours', 'active': true},
    {'name': 'Midnight Sale', 'discount': '30% OFF', 'category': 'Jeans', 'duration': '4 hours', 'active': false},
    {'name': 'Weekend Special', 'discount': '25% OFF', 'category': 'Tops & Blouses', 'duration': '48 hours', 'active': true},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _deals.length + 1,
      itemBuilder: (_, i) {
        if (i == _deals.length) {
          return GestureDetector(
            onTap: widget.onAddDeal,
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primary.withOpacity(0.3), style: BorderStyle.solid),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.add_circle_outline, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Text('Add New Flash Deal', style: TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w600)),
              ]),
            ),
          );
        }
        final d = _deals[i];
        final isActive = d['active'] as bool;
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primaryLight : AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isActive ? AppColors.primary.withOpacity(0.4) : AppColors.divider),
          ),
          child: Row(children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: isActive ? AppColors.accentGradient : AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.flash_on, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(d['name'] as String,
                  style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w700)),
                Text('${d['category']} • ${d['duration']}',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                const SizedBox(height: 4),
                Text(d['discount'] as String,
                  style: TextStyle(color: AppColors.accent, fontSize: 16, fontWeight: FontWeight.w800)),
              ]),
            ),
            Switch(
              value: isActive,
              onChanged: (_) => setState(() => _deals[i]['active'] = !isActive),
              activeColor: AppColors.accent,
            ),
          ]),
        );
      },
    );
  }
}
