import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  String _searchQuery = '';
  String _selectedSegment = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const FashionHiveAppBar(title: 'Users'),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snapshot) {
          // ── Loading ──────────────────────────────────────────────────
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.accent),
            );
          }

          // ── Error ────────────────────────────────────────────────────
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, color: AppColors.error, size: 48),
                  const SizedBox(height: 12),
                  Text('Failed to load users',
                      style: TextStyle(color: AppColors.textPrimary)),
                  Text('${snapshot.error}',
                      style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                ],
              ),
            );
          }

          // ── Map Firestore docs → display maps ────────────────────────
          final allDocs = snapshot.data?.docs ?? [];
          final allUsers = allDocs.map((doc) {
            final d = doc.data() as Map<String, dynamic>;
            return {
              'id': doc.id,
              'name': (d['name'] ?? d['displayName'] ?? 'Unknown').toString(),
              'email': (d['email'] ?? '').toString(),
              'phone': (d['phone'] ?? d['phoneNumber'] ?? '—').toString(),
              'status': (d['status'] ?? 'active').toString(),
              'segment': (d['segment'] ?? 'new').toString(),
              'totalOrders': (d['totalOrders'] ?? d['ordersCount'] ?? 0) as int,
              'totalSpent': ((d['totalSpent'] ?? d['amountSpent'] ?? 0) as num).toDouble(),
              'joinDate': d['createdAt'] is Timestamp
                  ? (d['createdAt'] as Timestamp).toDate()
                  : d['joinDate'] is Timestamp
                      ? (d['joinDate'] as Timestamp).toDate()
                      : DateTime.now(),
            };
          }).toList();

          // ── Filter by search + segment ───────────────────────────────
          final filtered = allUsers.where((u) {
            final q = _searchQuery.toLowerCase();
            final matchQuery = u['name'].toString().toLowerCase().contains(q) ||
                u['email'].toString().toLowerCase().contains(q);
            final matchSegment = _selectedSegment == 'All' ||
                u['segment'] == _selectedSegment;
            return matchQuery && matchSegment;
          }).toList();

          final totalCount = allUsers.length;
          final activeCount =
              allUsers.where((u) => u['status'] == 'active').length;
          final blockedCount =
              allUsers.where((u) => u['status'] == 'blocked').length;

          return Column(
            children: [
              // ── Search bar ─────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  style: const TextStyle(color: AppColors.textPrimary),
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: const InputDecoration(
                    hintText: 'Search by name or email...',
                    prefixIcon:
                        Icon(Icons.search, color: AppColors.textMuted, size: 20),
                  ),
                ),
              ),

              // ── Live count banner ──────────────────────────────────
              Container(
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.people_alt_outlined,
                        color: Colors.white, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text('Registered App Users',
                          style: GoogleFonts.dmSans(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w500)),
                    ),
                    RichText(
                      text: TextSpan(children: [
                        TextSpan(
                          text: '$totalCount',
                          style: GoogleFonts.dmSans(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        TextSpan(
                          text: '  ($activeCount active)',
                          style: GoogleFonts.dmSans(
                              color: Colors.white70, fontSize: 11),
                        ),
                      ]),
                    ),
                  ],
                ),
              ),

              // ── Segment chips ──────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Row(
                  children: [
                    _segmentChip('All', AppColors.info),
                    const SizedBox(width: 8),
                    _segmentChip('frequent', AppColors.success),
                    const SizedBox(width: 8),
                    _segmentChip('new', AppColors.accentGold),
                    const SizedBox(width: 8),
                    _segmentChip('inactive', AppColors.textMuted),
                  ],
                ),
              ),

              // ── Stats pills ────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: Row(
                  children: [
                    _statPill('$totalCount', 'Total', AppColors.info),
                    const SizedBox(width: 8),
                    _statPill('$activeCount', 'Active', AppColors.success),
                    const SizedBox(width: 8),
                    _statPill('$blockedCount', 'Blocked', AppColors.error),
                  ],
                ),
              ),

              // ── User List ──────────────────────────────────────────
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.person_search_outlined,
                                color: AppColors.textMuted, size: 52),
                            const SizedBox(height: 12),
                            Text(
                              totalCount == 0
                                  ? 'No users in the database yet'
                                  : 'No users match your search',
                              style: TextStyle(
                                  color: AppColors.textMuted, fontSize: 14),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding:
                            const EdgeInsets.fromLTRB(16, 0, 16, 100),
                        itemCount: filtered.length,
                        itemBuilder: (_, i) =>
                            _FirestoreUserCard(
                          userData: filtered[i],
                          onBlock: () async {
                            final uid = filtered[i]['id'] as String;
                            final current =
                                filtered[i]['status'] as String;
                            final next = current == 'blocked'
                                ? 'active'
                                : 'blocked';
                            await FirebaseFirestore.instance
                                .collection('users')
                                .doc(uid)
                                .update({'status': next});
                          },
                          onViewProfile: () =>
                              _showUserProfile(context, filtered[i]),
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _segmentChip(String label, Color color) {
    final selected = _selectedSegment == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedSegment = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.2) : AppColors.cardLight,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? color : AppColors.divider),
        ),
        child: Text(
          label[0].toUpperCase() + label.substring(1),
          style: TextStyle(
            color: selected ? color : AppColors.textMuted,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _statPill(String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$value $label',
        style: TextStyle(
            color: color, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  void _showUserProfile(
      BuildContext context, Map<String, dynamic> user) {
    final name = user['name'] as String;
    final email = user['email'] as String;
    final phone = user['phone'] as String;
    final status = user['status'] as String;
    final segment = user['segment'] as String;
    final orders = user['totalOrders'] as int;
    final spent = user['totalSpent'] as double;
    final joined = user['joinDate'] as DateTime;
    final uid = user['id'] as String;

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        maxChildSize: 0.92,
        builder: (_, ctrl) => SingleChildScrollView(
          controller: ctrl,
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                        color: AppColors.divider,
                        borderRadius: BorderRadius.circular(2))),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      gradient: AppColors.accentGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(
                        name.isNotEmpty
                            ? name
                                .split(' ')
                                .map((w) => w.isNotEmpty ? w[0] : '')
                                .take(2)
                                .join()
                            : '?',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name,
                            style: GoogleFonts.dmSans(
                                color: AppColors.textPrimary,
                                fontSize: 18,
                                fontWeight: FontWeight.w700)),
                        Text(email,
                            style: const TextStyle(
                                color: AppColors.textMuted, fontSize: 13)),
                        const SizedBox(height: 4),
                        StatusBadge(status: status),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  _profileStat('Orders', '$orders', AppColors.info),
                  const SizedBox(width: 12),
                  _profileStat('Spent',
                      '₹${spent.toStringAsFixed(0)}', AppColors.success),
                  const SizedBox(width: 12),
                  _profileStat(
                      'Segment',
                      segment[0].toUpperCase() + segment.substring(1),
                      AppColors.accent),
                ],
              ),
              const SizedBox(height: 20),
              _detailRow('Phone', phone),
              _detailRow('Joined',
                  '${joined.day}/${joined.month}/${joined.year}'),
              _detailRow('User ID', uid),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.history, size: 16),
                      label: const Text('Order History'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.info,
                        side: const BorderSide(color: AppColors.info),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GradientButton(
                      label: status == 'blocked' ? 'Unblock' : 'Block User',
                      icon: status == 'blocked'
                          ? Icons.lock_open_outlined
                          : Icons.block_outlined,
                      gradient: status == 'blocked'
                          ? AppColors.successGradient
                          : const LinearGradient(
                              colors: [AppColors.error, Color(0xFFFF6B6B)]),
                      onTap: () async {
                        final next =
                            status == 'blocked' ? 'active' : 'blocked';
                        await FirebaseFirestore.instance
                            .collection('users')
                            .doc(uid)
                            .update({'status': next});
                        if (context.mounted) Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileStat(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Text(value,
                style: TextStyle(
                    color: color,
                    fontSize: 16,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(label,
                style: const TextStyle(
                    color: AppColors.textMuted, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
              width: 90,
              child: Text(label,
                  style: const TextStyle(
                      color: AppColors.textMuted, fontSize: 12))),
          Expanded(
            child: Text(value,
                style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }
}

// ── Firestore-based User Card ───────────────────────────────────────────────
class _FirestoreUserCard extends StatelessWidget {
  final Map<String, dynamic> userData;
  final VoidCallback onBlock;
  final VoidCallback onViewProfile;

  const _FirestoreUserCard({
    required this.userData,
    required this.onBlock,
    required this.onViewProfile,
  });

  Color get segmentColor {
    switch (userData['segment'] as String) {
      case 'frequent':
        return AppColors.success;
      case 'new':
        return AppColors.accentGold;
      default:
        return AppColors.textMuted;
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = userData['name'] as String;
    final email = userData['email'] as String;
    final status = userData['status'] as String;
    final segment = userData['segment'] as String;
    final orders = userData['totalOrders'] as int;
    final spent = userData['totalSpent'] as double;

    final initials = name.isNotEmpty
        ? name
            .split(' ')
            .map((w) => w.isNotEmpty ? w[0] : '')
            .take(2)
            .join()
        : '?';

    return GestureDetector(
      onTap: onViewProfile,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: status == 'blocked'
                ? AppColors.error.withOpacity(0.4)
                : AppColors.divider,
          ),
        ),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: status == 'blocked'
                    ? const LinearGradient(
                        colors: [AppColors.error, Color(0xFFFF6B6B)])
                    : AppColors.accentGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  initials,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w800),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.dmSans(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(email,
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 11)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: segmentColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          segment[0].toUpperCase() + segment.substring(1),
                          style: TextStyle(color: segmentColor, fontSize: 10),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text('$orders orders',
                          style: const TextStyle(
                              color: AppColors.textMuted, fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
            // Spent + status
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '₹${spent.toStringAsFixed(0)}',
                  style: GoogleFonts.dmSans(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                StatusBadge(status: status),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
