import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'edit_profile_screen.dart';

class AdminProfileScreen extends StatelessWidget {
  const AdminProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const FashionHiveAppBar(title: 'Admin Profile', showBack: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 40),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryDark, AppColors.primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  // Shop logo — no background container, raw image
                  SizedBox(
                    width: 90, height: 90,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          decoration: BoxDecoration(
                            color: AppColors.accent,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Center(
                            child: Text('SS',
                              style: GoogleFonts.cormorantGaramond(
                                color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Siva Silks',
                    style: GoogleFonts.cormorantGaramond(
                      color: Colors.white, fontSize: 28, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('Super Admin',
                      style: GoogleFonts.dmSans(
                        color: AppColors.accentLight, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Shop Details
                  _sectionCard('🏪 Shop Details', [
                    _infoRow(Icons.store_outlined, 'Shop Name', 'Siva Silks'),
                    _infoRow(Icons.location_on_outlined, 'Location', 'Coimbatore, Tamil Nadu'),
                    _infoRow(Icons.calendar_today_outlined, 'Founded Year', '2005'),
                    _infoRow(Icons.category_outlined, 'Category', 'Silk Sarees & Ethnic Wear'),
                    _infoRow(Icons.language_outlined, 'Website', 'www.sivasilks.com'),
                  ]),
                  const SizedBox(height: 16),

                  // Owner Details
                  _sectionCard('👤 Owner Details', [
                    _infoRow(Icons.person_outline, 'Owner Name', 'Siva Kumar'),
                    _infoRow(Icons.phone_outlined, 'Contact', '+91 98765 43210'),
                    _infoRow(Icons.email_outlined, 'Email', 'admin@sivasilks.com'),
                  ]),
                  const SizedBox(height: 16),

                  // Staff & Operations
                  _sectionCard('👥 Staff & Operations', [
                    _infoRow(Icons.people_outline, 'Employees', '48 Working'),
                    _infoRow(Icons.access_time_outlined, 'Working Hours', '9:00 AM – 9:00 PM'),
                    _infoRow(Icons.weekend_outlined, 'Working Days', 'Mon – Sun'),
                    _infoRow(Icons.inventory_outlined, 'Products Listed', '1,240+'),
                  ]),
                  const SizedBox(height: 16),

                  // Quick Stats
                  _sectionCard('📊 Quick Stats', [
                    _infoRow(Icons.star_outline, 'Rating', '4.8 / 5.0'),
                    _infoRow(Icons.shopping_bag_outlined, 'Total Orders', '18,450+'),
                    _infoRow(Icons.people_alt_outlined, 'Loyal Customers', '3,200+'),
                    _infoRow(Icons.workspace_premium_outlined, 'Years in Business', '20 Years'),
                  ]),
                  const SizedBox(height: 16),

                  // Edit button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: AppColors.accentGradient,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.accent.withOpacity(0.35),
                            blurRadius: 12, offset: const Offset(0, 5)),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EditProfileScreen())),
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.edit_outlined, color: Colors.white, size: 18),
                                const SizedBox(width: 8),
                                Text('Edit Profile',
                                  style: GoogleFonts.dmSans(
                                    color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard(String title, List<Widget> rows) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Text(title,
              style: GoogleFonts.dmSans(
                color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w700),
            ),
          ),
          Divider(color: AppColors.divider, height: 1),
          ...rows,
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: AppColors.accent, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          ),
          Text(value,
            style: GoogleFonts.dmSans(
              color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
