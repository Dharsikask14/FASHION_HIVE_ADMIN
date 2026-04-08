import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _shopName, _ownerName, _location, _email, _phone,
      _website, _founded, _employees, _category, _hours, _days;

  @override
  void initState() {
    super.initState();
    _shopName   = TextEditingController(text: 'Siva Silks');
    _ownerName  = TextEditingController(text: 'Siva Kumar');
    _location   = TextEditingController(text: 'Coimbatore, Tamil Nadu');
    _email      = TextEditingController(text: 'admin@sivasilks.com');
    _phone      = TextEditingController(text: '+91 98765 43210');
    _website    = TextEditingController(text: 'www.sivasilks.com');
    _founded    = TextEditingController(text: '2005');
    _employees  = TextEditingController(text: '48');
    _category   = TextEditingController(text: 'Silk Sarees & Ethnic Wear');
    _hours      = TextEditingController(text: '9:00 AM – 9:00 PM');
    _days       = TextEditingController(text: 'Mon – Sun');
  }

  @override
  void dispose() {
    for (final c in [_shopName, _ownerName, _location, _email, _phone,
        _website, _founded, _employees, _category, _hours, _days]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            const Text('Profile updated successfully'),
          ]),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const FashionHiveAppBar(title: 'Edit Profile', showBack: true),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Logo section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primaryDark, AppColors.primary],
                    begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        SizedBox(
                          width: 80, height: 80,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset('assets/images/logo.png',
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => Container(
                                decoration: BoxDecoration(
                                  color: AppColors.accent,
                                  borderRadius: BorderRadius.circular(20)),
                                child: Center(child: Text('SS',
                                  style: GoogleFonts.cormorantGaramond(
                                    color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800))),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0, right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: AppColors.accent,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2)),
                            child: const Icon(Icons.camera_alt, color: Colors.white, size: 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text('Tap to change logo',
                      style: TextStyle(color: AppColors.accentLight, fontSize: 12)),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              _section('Shop Details', Icons.store_outlined, [
                _field('Shop Name', _shopName, Icons.store_outlined, required: true),
                _field('Category', _category, Icons.category_outlined),
                _field('Website', _website, Icons.language_outlined),
                _field('Founded Year', _founded, Icons.calendar_today_outlined,
                  keyboardType: TextInputType.number),
              ]),
              const SizedBox(height: 16),

              _section('Owner Details', Icons.person_outline, [
                _field('Owner Name', _ownerName, Icons.person_outline, required: true),
                _field('Email', _email, Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress, required: true),
                _field('Phone', _phone, Icons.phone_outlined,
                  keyboardType: TextInputType.phone),
              ]),
              const SizedBox(height: 16),

              _section('Location & Operations', Icons.location_on_outlined, [
                _field('Location', _location, Icons.location_on_outlined, required: true),
                _field('No. of Employees', _employees, Icons.people_outline,
                  keyboardType: TextInputType.number),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () => _showManageEmployees(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                    ),
                    child: Row(children: [
                      Icon(Icons.group_add_outlined, color: AppColors.primary, size: 18),
                      const SizedBox(width: 10),
                      Text('Manage Employee List', style: TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w600)),
                      const Spacer(),
                      Icon(Icons.chevron_right, color: AppColors.primary, size: 18),
                    ]),
                  ),
                ),
                _field('Working Hours', _hours, Icons.access_time_outlined),
                _field('Working Days', _days, Icons.weekend_outlined),
              ]),
              const SizedBox(height: 28),

              // Save button
              SizedBox(
                width: double.infinity, height: 52,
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
                      onTap: _save,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.save_outlined, color: Colors.white, size: 20),
                          const SizedBox(width: 8),
                          Text('Save Changes',
                            style: GoogleFonts.dmSans(
                              color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }


  void _showManageEmployees(BuildContext ctx) {
    final employees = [
      {'name': 'Meena Devi', 'role': 'Store Manager', 'phone': '+91 98765 11111'},
      {'name': 'Rajan K.', 'role': 'Sales Executive', 'phone': '+91 98765 22222'},
      {'name': 'Priya S.', 'role': 'Cashier', 'phone': '+91 98765 33333'},
      {'name': 'Arjun R.', 'role': 'Stock In-charge', 'phone': '+91 98765 44444'},
    ];

    showModalBottomSheet(
      context: ctx, isScrollControlled: true, backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (bctx) => StatefulBuilder(builder: (bctx, setEmpState) => Container(
        height: MediaQuery.of(ctx).size.height * 0.75,
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          Row(children: [
            Icon(Icons.people_outline, color: AppColors.accent),
            const SizedBox(width: 8),
            Text('Employee List', style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 17, fontWeight: FontWeight.w700)),
            const Spacer(),
            GestureDetector(
              onTap: () => _addEmployeeDialog(bctx, employees, setEmpState),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(gradient: AppColors.accentGradient, borderRadius: BorderRadius.circular(20)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.add, color: Colors.white, size: 14),
                  const SizedBox(width: 4),
                  const Text('Add', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                ]),
              ),
            ),
          ]),
          const SizedBox(height: 16),
          Expanded(child: ListView.separated(
            itemCount: employees.length,
            separatorBuilder: (_, __) => Divider(color: AppColors.divider, height: 1),
            itemBuilder: (_, i) {
              final e = employees[i];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.primaryLight,
                  child: Text(e['name']![0], style: TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.w700)),
                ),
                title: Text(e['name']!, style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w600)),
                subtitle: Text(e['role']!, style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.phone_outlined, color: AppColors.accent, size: 16),
                  const SizedBox(width: 4),
                  Text(e['phone']!.substring(e['phone']!.length - 5), style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => setEmpState(() => employees.removeAt(i)),
                    child: Icon(Icons.delete_outline, color: AppColors.error, size: 18),
                  ),
                ]),
              );
            },
          )),
        ]),
      )),
    );
  }

  void _addEmployeeDialog(BuildContext ctx, List<Map<String,String>> employees, StateSetter setEmpState) {
    final nameCtrl = TextEditingController();
    final roleCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    showDialog(context: ctx, builder: (_) => AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text('Add Employee', style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextFormField(controller: nameCtrl, style: TextStyle(color: AppColors.textPrimary),
          decoration: InputDecoration(labelText: 'Full Name *', prefixIcon: Icon(Icons.person_outline, color: AppColors.accent, size: 18))),
        const SizedBox(height: 12),
        TextFormField(controller: roleCtrl, style: TextStyle(color: AppColors.textPrimary),
          decoration: InputDecoration(labelText: 'Position / Role *', prefixIcon: Icon(Icons.work_outline, color: AppColors.accent, size: 18))),
        const SizedBox(height: 12),
        TextFormField(controller: phoneCtrl, keyboardType: TextInputType.phone, style: TextStyle(color: AppColors.textPrimary),
          decoration: InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone_outlined, color: AppColors.accent, size: 18))),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel', style: TextStyle(color: AppColors.textMuted))),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.accent),
          onPressed: () {
            if (nameCtrl.text.trim().isEmpty || roleCtrl.text.trim().isEmpty) {
              ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
                content: Text('Name and Role are required'),
                backgroundColor: AppColors.error, behavior: SnackBarBehavior.floating));
              return;
            }
            setEmpState(() => employees.add({'name': nameCtrl.text.trim(), 'role': roleCtrl.text.trim(), 'phone': phoneCtrl.text.trim().isEmpty ? 'N/A' : phoneCtrl.text.trim()}));
            Navigator.pop(ctx);
          },
          child: Text('Add', style: TextStyle(color: Colors.white)),
        ),
      ],
    ));
  }

  Widget _section(String title, IconData icon, List<Widget> fields) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Row(
              children: [
                Icon(icon, color: AppColors.accent, size: 18),
                const SizedBox(width: 8),
                Text(title,
                  style: GoogleFonts.dmSans(
                    color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.divider),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: fields.asMap().entries.map((e) => Padding(
                padding: EdgeInsets.only(bottom: e.key < fields.length - 1 ? 14 : 0),
                child: e.value,
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(String label, TextEditingController ctrl, IconData icon,
      {bool required = false, TextInputType keyboardType = TextInputType.text}) {
    return TextFormField(
      controller: ctrl,
      keyboardType: keyboardType,
      style: TextStyle(color: AppColors.textPrimary, fontSize: 14),
      validator: required ? (v) => (v == null || v.isEmpty) ? '$label is required' : null : null,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: AppColors.textSecondary, fontSize: 13),
        prefixIcon: Icon(icon, color: AppColors.accent, size: 18),
        filled: true,
        fillColor: AppColors.surfaceVariant,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.divider)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.divider)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.accent, width: 1.5)),
      ),
    );
  }
}
