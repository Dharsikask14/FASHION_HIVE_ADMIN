import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'login_screen.dart';
import 'edit_profile_screen.dart';
import 'admin_profile_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailAlerts = true;
  bool _lowStockAlerts = true;
  bool _orderAlerts = true;
  bool _darkMode = true;
  bool _twoFactor = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const FashionHiveAppBar(title: 'Settings', showBack: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile card
            _buildProfileCard(),
            const SizedBox(height: 20),
            // Sections
            _buildSection('Notifications', [
              _switchTile('Push Notifications', Icons.notifications_outlined, _pushNotifications, (v) => setState(() => _pushNotifications = v)),
              _switchTile('Email Alerts', Icons.email_outlined, _emailAlerts, (v) => setState(() => _emailAlerts = v)),
              _switchTile('Low Stock Alerts', Icons.inventory_2_outlined, _lowStockAlerts, (v) => setState(() => _lowStockAlerts = v)),
              _switchTile('Order Updates', Icons.receipt_outlined, _orderAlerts, (v) => setState(() => _orderAlerts = v)),
            ]),
            const SizedBox(height: 16),
            _buildSection('Appearance', [
              _switchTile('Dark Mode', Icons.dark_mode_outlined, _darkMode, (v) => setState(() => _darkMode = v)),
            ]),
            const SizedBox(height: 16),
            _buildSection('Security', [
              _switchTile('Two-Factor Auth', Icons.security_outlined, _twoFactor, (v) => setState(() => _twoFactor = v)),
              _navTile('Change Password', Icons.lock_outline, () => _showChangePassword()),
              _navTile('Activity Log', Icons.history, () => _showActivityLog()),
            ]),
            const SizedBox(height: 16),
            _buildSection('Store Configuration', [
              _navTile('Payment Gateway', Icons.payment_outlined, () => _showPaymentGateway()),
              _navTile('Shipping Charges', Icons.local_shipping_outlined, () => _showShippingCharges()),
              _navTile('Tax Settings', Icons.calculate_outlined, () => _showTaxSettings()),
              _navTile('App Branding', Icons.palette_outlined, () => _showAppBranding()),
              _navTile('Admin Permissions', Icons.admin_panel_settings_outlined, () => _showAdminPermissions()),
            ]),
            const SizedBox(height: 16),
            _buildSection('Support', [
              _navTile('Help & Documentation', Icons.help_outline, () => _showHelp()),
              _navTile('Contact Support', Icons.support_agent_outlined, () => _showContactSupport()),
              _navTile('About Siva Silks', Icons.info_outline, () => _showAbout()),
            ]),
            const SizedBox(height: 20),
            // Logout button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.error.withOpacity(0.4)),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: _logout,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.logout, color: AppColors.error, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Sign Out',
                          style: GoogleFonts.dmSans(
                            color: AppColors.error,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // ── Delete Account button ─────────────────────────────────────
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton.icon(
                onPressed: _deleteAndCreate,
                icon: const Icon(Icons.no_accounts_outlined,
                    size: 18, color: AppColors.error),
                label: Text(
                  'Delete Account & Create New',
                  style: GoogleFonts.dmSans(
                    color: AppColors.error,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side:
                      BorderSide(color: AppColors.error.withOpacity(0.6)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                'Fashion Hive Admin v1.0.0',
                style: TextStyle(color: AppColors.textMuted, fontSize: 11),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminProfileScreen())),
      child: Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              gradient: AppColors.accentGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Center(
                  child: Text('SA', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Super Admin',
                  style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 17, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                const Text('admin@fashionhive.com', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                const SizedBox(height: 6),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    gradient: AppColors.accentGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('Super Admin', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EditProfileScreen())),
            icon: Icon(Icons.edit_outlined, color: AppColors.accent, size: 20),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> tiles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 4, bottom: 10),
          child: Text(
            title,
            style: GoogleFonts.dmSans(
              color: AppColors.textMuted,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            children: tiles.asMap().entries.map((e) {
              final isLast = e.key == tiles.length - 1;
              return Column(
                children: [
                  e.value,
                  if (!isLast) const Divider(height: 1, indent: 56, color: AppColors.divider),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _switchTile(String title, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.accent, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: TextStyle(color: AppColors.textPrimary, fontSize: 14))),
          Switch(value: value, onChanged: onChanged, activeColor: AppColors.accent),
        ],
      ),
    );
  }

  Widget _navTile(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.accent.withOpacity(0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.accent, size: 18),
      ),
      title: Text(title, style: TextStyle(color: AppColors.textPrimary, fontSize: 14)),
      trailing: Icon(Icons.chevron_right, color: AppColors.textMuted, size: 20),
      contentPadding: EdgeInsets.symmetric(horizontal: 16),
      dense: true,
    );
  }

  void _showChangePassword() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Change Password', style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(obscureText: true, style: TextStyle(color: AppColors.textPrimary), decoration: InputDecoration(labelText: 'Current Password')),
            const SizedBox(height: 12),
            TextFormField(obscureText: true, style: TextStyle(color: AppColors.textPrimary), decoration: InputDecoration(labelText: 'New Password')),
            const SizedBox(height: 12),
            TextFormField(obscureText: true, style: TextStyle(color: AppColors.textPrimary), decoration: InputDecoration(labelText: 'Confirm New Password')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel', style: TextStyle(color: AppColors.textMuted))),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Update')),
        ],
      ),
    );
  }

  void _showAbout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                color: AppColors.primaryDark,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: AppColors.primaryDark.withOpacity(0.4), blurRadius: 16, spreadRadius: 2)],
              ),
              child: ClipOval(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Image.asset('assets/images/logo.png', fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Center(child: Text('SS', style: GoogleFonts.cormorantGaramond(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)))),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('Siva Silks Admin', style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w700), textAlign: TextAlign.center),
            const SizedBox(height: 6),
            Text('Version 1.0.0', style: TextStyle(color: AppColors.textMuted, fontSize: 12), textAlign: TextAlign.center),
            const SizedBox(height: 4),
            Text('Built with Flutter', style: TextStyle(color: AppColors.textMuted, fontSize: 12), textAlign: TextAlign.center),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                Icon(Icons.store_outlined, color: AppColors.primary, size: 16),
                const SizedBox(width: 8),
                Expanded(child: Text('Siva Silks, Coimbatore, Tamil Nadu', style: TextStyle(color: AppColors.primaryDark, fontSize: 12))),
              ]),
            ),
          ],
        ),
        actions: [
          Center(child: TextButton(onPressed: () => Navigator.pop(context), child: Text('Close', style: TextStyle(color: AppColors.accent)))),
        ],
      ),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Sign Out?', style: TextStyle(color: AppColors.textPrimary)),
        content: const Text('Are you sure you want to sign out?', style: TextStyle(color: AppColors.textMuted)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel', style: TextStyle(color: AppColors.textMuted))),
          ElevatedButton(
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (_) => false,
            ),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  void _showActivityLog() {
    final logs = [
      {'action': 'Product Added', 'detail': 'Kanjivaram Silk Saree - Red', 'time': '2 min ago', 'icon': Icons.add_box_outlined},
      {'action': 'Order Processed', 'detail': 'Order #ORD-1042 marked delivered', 'time': '1 hr ago', 'icon': Icons.receipt_long_outlined},
      {'action': 'Stock Updated', 'detail': 'Bridal Collection - 20 units added', 'time': '3 hr ago', 'icon': Icons.inventory_outlined},
      {'action': 'User Blocked', 'detail': 'User ID #U-229 blocked', 'time': 'Yesterday', 'icon': Icons.block_outlined},
      {'action': 'Coupon Created', 'detail': 'SILK20 - 20% off all silk', 'time': '2 days ago', 'icon': Icons.local_offer_outlined},
      {'action': 'Settings Changed', 'detail': 'Shipping charges updated', 'time': '3 days ago', 'icon': Icons.settings_outlined},
    ];
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        padding: EdgeInsets.all(20),
        child: Column(children: [
          Row(children: [
            Icon(Icons.history, color: AppColors.accent),
            SizedBox(width: 8),
            Text('Activity Log', style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 17, fontWeight: FontWeight.w700)),
          ]),
          SizedBox(height: 16),
          Expanded(child: ListView.separated(
            itemCount: logs.length, separatorBuilder: (_, __) => Divider(color: AppColors.divider, height: 1),
            itemBuilder: (_, i) {
              final l = logs[i];
              return ListTile(
                leading: Container(padding: EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.accent.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                  child: Icon(l['icon'] as IconData, color: AppColors.accent, size: 18)),
                title: Text(l['action'] as String, style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w600)),
                subtitle: Text(l['detail'] as String, style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                trailing: Text(l['time'] as String, style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
              );
            },
          )),
        ]),
      ),
    );
  }

  void _showPaymentGateway() => _showSettingsDialog('Payment Gateway', [
    _settingRow('Razorpay', 'Connected', true), _settingRow('PayU', 'Disconnected', false),
    _settingRow('Stripe', 'Disconnected', false), _settingRow('UPI', 'Connected', true),
  ]);

  void _showShippingCharges() => _showEditableDialog('Shipping Charges', [
    {'label': 'Standard Delivery', 'value': '₹50'}, {'label': 'Express Delivery', 'value': '₹120'},
    {'label': 'Free Shipping Above', 'value': '₹999'}, {'label': 'COD Charges', 'value': '₹30'},
  ]);

  void _showTaxSettings() => _showEditableDialog('Tax Settings', [
    {'label': 'GST Rate', 'value': '12%'}, {'label': 'IGST Rate', 'value': '18%'},
    {'label': 'SGST Rate', 'value': '6%'}, {'label': 'CGST Rate', 'value': '6%'},
  ]);

  void _showAppBranding() {
    showDialog(context: context, builder: (_) => AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Row(children: [Icon(Icons.palette_outlined, color: AppColors.accent), SizedBox(width: 8), Text('App Branding', style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w700))]),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        _brandingRow('Primary Colour', Color(0xFF2E5B8A)), _brandingRow('Accent Colour', Color(0xFF2A8F8F)),
        _brandingRow('Gold Colour', Color(0xFFBF9430)), SizedBox(height: 8),
        Text('Tap a colour to change it', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
      ]),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Done', style: TextStyle(color: AppColors.accent)))],
    ));
  }

  Widget _brandingRow(String label, Color color) => Padding(
    padding: EdgeInsets.only(bottom: 12),
    child: Row(children: [
      Container(width: 32, height: 32, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8))),
      SizedBox(width: 12),
      Expanded(child: Text(label, style: TextStyle(color: AppColors.textPrimary, fontSize: 13))),
      Icon(Icons.chevron_right, color: AppColors.textMuted, size: 18),
    ]),
  );

  void _showAdminPermissions() {
    final roles = [
      {'name': 'Super Admin', 'perms': 'Full Access', 'icon': Icons.admin_panel_settings},
      {'name': 'Manager', 'perms': 'Products, Orders, Users', 'icon': Icons.manage_accounts_outlined},
      {'name': 'Staff', 'perms': 'Orders, Inventory', 'icon': Icons.person_outline},
    ];
    showModalBottomSheet(context: context, backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(padding: EdgeInsets.all(20), child: Column(mainAxisSize: MainAxisSize.min, children: [
        Row(children: [Icon(Icons.admin_panel_settings_outlined, color: AppColors.accent), SizedBox(width: 8),
          Text('Admin Permissions', style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 17, fontWeight: FontWeight.w700))]),
        SizedBox(height: 16),
        ...roles.map((r) => Container(margin: EdgeInsets.only(bottom: 10), padding: EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.divider)),
          child: Row(children: [
            Icon(r['icon'] as IconData, color: AppColors.accent, size: 22),
            SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(r['name'] as String, style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w600)),
              Text(r['perms'] as String, style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
            ])),
            Icon(Icons.edit_outlined, color: AppColors.accent, size: 18),
          ]),
        )),
      ])),
    );
  }

  void _showHelp() => showDialog(context: context, builder: (_) => AlertDialog(
    backgroundColor: AppColors.surface,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    title: Row(children: [
      Container(width: 36, height: 36, decoration: BoxDecoration(color: AppColors.primaryDark, shape: BoxShape.circle),
        child: Icon(Icons.help_outline, color: Colors.white, size: 18)),
      const SizedBox(width: 10),
      Flexible(child: Text('Help & Documentation', style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 15))),
    ]),
    content: Column(mainAxisSize: MainAxisSize.min, children: [
      _helpItem(Icons.video_library_outlined, 'Video Tutorials', 'Learn how to use the admin panel'),
      _helpItem(Icons.description_outlined, 'User Guide PDF', 'Download complete documentation'),
      _helpItem(Icons.quiz_outlined, 'FAQs', 'Frequently asked questions'),
      _helpItem(Icons.bug_report_outlined, 'Report a Bug', 'Help us improve the app'),
    ]),
    actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Close', style: TextStyle(color: AppColors.accent)))],
  ));

  Widget _helpItem(IconData icon, String title, String sub) => ListTile(
    leading: Icon(icon, color: AppColors.accent, size: 20),
    title: Text(title, style: TextStyle(color: AppColors.textPrimary, fontSize: 13)),
    subtitle: Text(sub, style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
    trailing: Icon(Icons.open_in_new, color: AppColors.textMuted, size: 16),
    contentPadding: EdgeInsets.zero, dense: true,
  );

  void _showContactSupport() => showDialog(context: context, builder: (_) => AlertDialog(
    backgroundColor: AppColors.surface,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    title: Row(children: [
      Container(width: 36, height: 36, decoration: BoxDecoration(color: AppColors.primaryDark, shape: BoxShape.circle),
        child: Icon(Icons.support_agent_outlined, color: Colors.white, size: 18)),
      const SizedBox(width: 10),
      Flexible(child: Text('Contact Support', style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 15))),
    ]),
    content: Column(mainAxisSize: MainAxisSize.min, children: [
      _contactItem(Icons.phone_outlined, 'Call Us', '+91 98765 43210'),
      _contactItem(Icons.email_outlined, 'Email', 'support@sivasilks.com'),
      _contactItem(Icons.chat_outlined, 'Live Chat', 'Available 9 AM – 9 PM'),
      _contactItem(Icons.location_on_outlined, 'Visit Us', 'Coimbatore, Tamil Nadu'),
    ]),
    actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Close', style: TextStyle(color: AppColors.accent)))],
  ));

  Widget _contactItem(IconData icon, String label, String value) => Padding(
    padding: EdgeInsets.only(bottom: 12),
    child: Row(children: [
      Container(padding: EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.accent.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: AppColors.accent, size: 18)),
      SizedBox(width: 12),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
        Text(value, style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w600)),
      ]),
    ]),
  );

  void _showSettingsDialog(String title, List<Widget> rows) => showDialog(context: context,
    builder: (_) => AlertDialog(backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(title, style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      content: Column(mainAxisSize: MainAxisSize.min, children: rows),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Close', style: TextStyle(color: AppColors.accent)))],
    ));

  Widget _settingRow(String name, String status, bool connected) => Padding(
    padding: EdgeInsets.only(bottom: 12),
    child: Row(children: [
      Icon(connected ? Icons.check_circle : Icons.radio_button_unchecked, color: connected ? AppColors.success : AppColors.textMuted, size: 20),
      SizedBox(width: 10),
      Expanded(child: Text(name, style: TextStyle(color: AppColors.textPrimary, fontSize: 13))),
      Text(status, style: TextStyle(color: connected ? AppColors.success : AppColors.error, fontSize: 12, fontWeight: FontWeight.w600)),
    ]),
  );

  void _showEditableDialog(String title, List<Map<String,String>> fields) {
    final ctrls = fields.map((f) => TextEditingController(text: f['value'])).toList();
    showDialog(context: context, builder: (_) => AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(title, style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min,
        children: List.generate(fields.length, (i) => Padding(padding: EdgeInsets.only(bottom: 12),
          child: TextFormField(controller: ctrls[i], style: TextStyle(color: AppColors.textPrimary),
            decoration: InputDecoration(labelText: fields[i]['label'], labelStyle: TextStyle(color: AppColors.textSecondary))))))),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: TextStyle(color: AppColors.textMuted))),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.accent),
          onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$title saved'), backgroundColor: AppColors.success, behavior: SnackBarBehavior.floating)); },
          child: Text('Save', style: TextStyle(color: Colors.white))),
      ],
    ));
  }

  // ── Delete account & open Create Account sheet ──────────────────────────────
  void _deleteAndCreate() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Account?',
            style: TextStyle(color: AppColors.textPrimary)),
        content: const Text(
          'This will permanently delete the current admin account. You will need to create a new one to continue.',
          style: TextStyle(color: AppColors.textMuted, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel', style: TextStyle(color: AppColors.textMuted)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await FirebaseFirestore.instance.collection('admin').doc(user.uid).delete();
        await user.delete();
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(e.code == 'requires-recent-login'
              ? 'Please sign in again before deleting the account.'
              : (e.message ?? 'Delete failed')),
          backgroundColor: AppColors.error,
        ));
      }
      return;
    }

    if (mounted) {
      // ignore: use_build_context_synchronously
      _showCreateAccountSheet();
    }
  }

  void _showCreateAccountSheet() {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    bool creating = false;
    bool obscure = true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom,
              left: 24, right: 24, top: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 40, height: 4,
                    decoration: BoxDecoration(
                        color: AppColors.divider,
                        borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                const SizedBox(height: 20),
                Text('Create Admin Account',
                    style: GoogleFonts.dmSans(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                const Text('Fill in your details to create a new account.',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
                const SizedBox(height: 24),
                TextFormField(
                  controller: nameCtrl,
                  style: const TextStyle(color: AppColors.textPrimary),
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: Icon(Icons.person_outline, color: AppColors.accent, size: 20),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(color: AppColors.textPrimary),
                  decoration: const InputDecoration(
                    labelText: 'Email Address',
                    prefixIcon: Icon(Icons.email_outlined, color: AppColors.accent, size: 20),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: passCtrl,
                  obscureText: obscure,
                  style: const TextStyle(color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline, color: AppColors.accent, size: 20),
                    suffixIcon: IconButton(
                      onPressed: () => setSheet(() => obscure = !obscure),
                      icon: Icon(
                        obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: AppColors.textMuted, size: 20,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: creating
                      ? Container(
                          decoration: BoxDecoration(
                            gradient: AppColors.accentGradient,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: SizedBox(
                              width: 24, height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor: AlwaysStoppedAnimation(Colors.white),
                              ),
                            ),
                          ),
                        )
                      : Container(
                          decoration: BoxDecoration(
                            gradient: AppColors.accentGradient,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.accent.withOpacity(0.4),
                                blurRadius: 12, offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () async {
                                final name = nameCtrl.text.trim();
                                final email = emailCtrl.text.trim();
                                final pass = passCtrl.text.trim();
                                if (name.isEmpty || email.isEmpty || pass.isEmpty) {
                                  ScaffoldMessenger.of(ctx).showSnackBar(
                                      const SnackBar(content: Text('All fields are required')));
                                  return;
                                }
                                if (pass.length < 6) {
                                  ScaffoldMessenger.of(ctx).showSnackBar(
                                      const SnackBar(content: Text('Password must be at least 6 characters')));
                                  return;
                                }
                                setSheet(() => creating = true);
                                try {
                                  final cred = await FirebaseAuth.instance
                                      .createUserWithEmailAndPassword(email: email, password: pass);
                                  await FirebaseFirestore.instance
                                      .collection('admin')
                                      .doc(cred.user!.uid)
                                      .set({
                                    'uid': cred.user!.uid,
                                    'name': name,
                                    'email': email,
                                    'role': 'admin',
                                    'createdAt': FieldValue.serverTimestamp(),
                                  });
                                  if (ctx.mounted) {
                                    // ignore: use_build_context_synchronously
                                    Navigator.pop(ctx);
                                    // ignore: use_build_context_synchronously
                                    Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                                      (_) => false,
                                    );
                                  }
                                } on FirebaseAuthException catch (e) {
                                  setSheet(() => creating = false);
                                  if (ctx.mounted) {
                                    // ignore: use_build_context_synchronously
                                    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
                                      content: Text(e.message ?? 'Account creation failed'),
                                      backgroundColor: AppColors.error,
                                    ));
                                  }
                                }
                              },
                              child: Center(
                                child: Text('Create Account',
                                    style: GoogleFonts.dmSans(
                                        color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                              ),
                            ),
                          ),
                        ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

}