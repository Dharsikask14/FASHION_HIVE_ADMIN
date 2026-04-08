import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../models/models.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final List<Product> _products = List.from(DummyData.products);
  String _searchQuery = '';
  String _selectedCategory = 'All';
  final _categories = [
    'All', 'Silk Sarees', 'Kanjivaram Silk', 'Banarasi Silk', 'Chiffon Sarees',
    'Cotton Sarees', 'Bridal Collection', 'Lehengas', 'Anarkali Suits',
    'Salwar Kameez', 'Kurtas', 'Dupattas', 'Indo-Western', 'Accessories',
  ];

  List<Product> get _filtered {
    return _products.where((p) {
      final matchQuery = p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          p.brand.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchCat = _selectedCategory == 'All' || p.category == _selectedCategory;
      return matchQuery && matchCat;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: FashionHiveAppBar(
        title: 'Products',
        actions: [
          IconButton(
            onPressed: _showAddProductSheet,
            icon: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: AppColors.accentGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.add, color: Colors.white, size: 18),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildCategoryFilter(),
          _buildProductStats(),
          Expanded(child: _buildProductList()),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: TextField(
        style: TextStyle(color: AppColors.textPrimary),
        onChanged: (v) => setState(() => _searchQuery = v),
        decoration: InputDecoration(
          hintText: 'Search products...',
          prefixIcon: Icon(Icons.search, color: AppColors.textMuted, size: 20),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  onPressed: () => setState(() => _searchQuery = ''),
                  icon: Icon(Icons.close, color: AppColors.textMuted, size: 18),
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        itemBuilder: (_, i) {
          final selected = _categories[i] == _selectedCategory;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = _categories[i]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(right: 8),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                gradient: selected ? AppColors.accentGradient : null,
                color: selected ? null : AppColors.cardLight,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected ? Colors.transparent : AppColors.divider,
                ),
              ),
              child: Text(
                _categories[i],
                style: TextStyle(
                  color: selected ? Colors.white : AppColors.textMuted,
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductStats() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        children: [
          Text(
            '${_filtered.length} Products',
            style: TextStyle(color: AppColors.textMuted, fontSize: 12),
          ),
          const Spacer(),
          Text(
            '${_products.where((p) => p.stock < 10).length} Low Stock',
            style: TextStyle(color: AppColors.warning, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildProductList() {
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 100),
      itemCount: _filtered.length,
      itemBuilder: (_, i) => _ProductCard(
        product: _filtered[i],
        onEdit: () => _showEditProductSheet(_filtered[i]),
        onDelete: () => _deleteProduct(_filtered[i].id),
        onToggle: () => setState(() => _filtered[i].isActive = !_filtered[i].isActive),
      ),
    );
  }

  void _deleteProduct(String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Product?', style: TextStyle(color: AppColors.textPrimary)),
        content: const Text('This action cannot be undone.', style: TextStyle(color: AppColors.textMuted)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel', style: TextStyle(color: AppColors.textMuted))),
          ElevatedButton(
            onPressed: () {
              setState(() => _products.removeWhere((p) => p.id == id));
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showAddProductSheet() => _showProductSheet(null);
  void _showEditProductSheet(Product p) => _showProductSheet(p);

  void _showProductSheet(Product? product) {
    final nameCtrl = TextEditingController(text: product?.name ?? '');
    final priceCtrl = TextEditingController(text: product?.price.toString() ?? '');
    final stockCtrl = TextEditingController(text: product?.stock.toString() ?? '');
    final brandCtrl = TextEditingController(text: product?.brand ?? '');
    final descCtrl = TextEditingController(text: product?.description ?? '');
    String selectedCat = product?.category ?? 'Silk Sarees';

    final formKey = GlobalKey<FormState>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      product == null ? 'Add Product' : 'Edit Product',
                      style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                    const Spacer(),
                    IconButton(onPressed: () => Navigator.pop(ctx), icon: Icon(Icons.close, color: AppColors.textMuted)),
                  ],
                ),
                const SizedBox(height: 16),
                // Image only picker
                StatefulBuilder(builder: (ctx2, setImg) {
                  return GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Row(children: [Icon(Icons.image, color: Colors.white, size: 16), SizedBox(width: 8), Text('Image picker — connect image_picker plugin')]),
                        backgroundColor: AppColors.accent, behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ));
                    },
                    child: Container(
                      height: 110,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_photo_alternate_outlined, color: AppColors.accent, size: 34),
                            SizedBox(height: 6),
                            Text('Tap to upload product image', style: TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w500)),
                            SizedBox(height: 2),
                            Text('JPG, PNG only', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 16),
                _buildField('Product Name', nameCtrl, 'e.g. Floral Wrap Dress', required: true),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _buildField('Price (₹)', priceCtrl, '0.00', isNumber: true, required: true)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildField('Stock', stockCtrl, '0', isNumber: true, required: true)),
                  ],
                ),
                const SizedBox(height: 12),
                _buildField('Brand', brandCtrl, 'Brand name'),
                const SizedBox(height: 12),
                // Category dropdown
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.cardLight,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedCat,
                      dropdownColor: AppColors.surface,
                      isExpanded: true,
                      style: TextStyle(color: AppColors.textPrimary, fontSize: 14),
                      icon: Icon(Icons.keyboard_arrow_down, color: AppColors.textMuted),
                      items: [
                        'Silk Sarees', 'Kanjivaram Silk', 'Banarasi Silk', 'Chiffon Sarees',
                        'Cotton Sarees', 'Georgette Sarees', 'Bridal Collection', 'Lehengas',
                        'Anarkali Suits', 'Salwar Kameez', 'Churidar Sets', 'Palazzo Sets',
                        'Kurtas', 'Dupattas', 'Blouses', 'Petticoats',
                        'Ethnic Gowns', 'Sharara Sets', 'Indo-Western', 'Accessories',
                      ].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                      onChanged: (v) => setModalState(() => selectedCat = v!),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _buildField('Description', descCtrl, 'Product description...', maxLines: 3),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: GradientButton(
                    label: product == null ? 'Add Product' : 'Save Changes',
                    icon: product == null ? Icons.add : Icons.save_outlined,
                    onTap: () {
                      if (!formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Row(children: [Icon(Icons.error_outline, color: Colors.white, size: 16), SizedBox(width: 8), Text('Please fill all required fields')]),
                          backgroundColor: AppColors.error, behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ));
                        return;
                      }
                      if (product == null) {
                        final newP = Product(
                          id: 'P${_products.length + 1}',
                          name: nameCtrl.text,
                          category: selectedCat,
                          subcategory: 'Casual',
                          price: double.tryParse(priceCtrl.text) ?? 0,
                          stock: int.tryParse(stockCtrl.text) ?? 0,
                          imageUrl: '',
                          brand: brandCtrl.text,
                          description: descCtrl.text,
                          createdAt: DateTime.now(),
                        );
                        setState(() => _products.add(newP));
                      } else {
                        setState(() {
                          product.name = nameCtrl.text;
                          product.price = double.tryParse(priceCtrl.text) ?? product.price;
                          product.stock = int.tryParse(stockCtrl.text) ?? product.stock;
                          product.brand = brandCtrl.text;
                          product.description = descCtrl.text;
                          product.category = selectedCat;
                        });
                      }
                      Navigator.pop(ctx);
                    },
                  ),
                ),
                const SizedBox(height: 16),
              ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController ctrl, String hint, {bool isNumber = false, int maxLines = 1, bool required = false}) {
    return TextFormField(
      controller: ctrl,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      maxLines: maxLines,
      style: TextStyle(color: AppColors.textPrimary),
      validator: required ? (v) => (v == null || v.trim().isEmpty) ? 'Please enter $label' : null : null,
      decoration: InputDecoration(
        labelText: label + (required ? ' *' : ''),
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.textMuted, fontSize: 13),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onToggle;

  const _ProductCard({
    required this.product,
    required this.onEdit,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: product.stock < 10 ? AppColors.warning.withOpacity(0.4) : AppColors.divider,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Product image placeholder
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: AppColors.accentGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.checkroom, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: GoogleFonts.dmSans(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(product.brand, style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(product.category, style: TextStyle(color: AppColors.accent, fontSize: 10)),
                        ),
                        const SizedBox(width: 6),
                        Icon(Icons.star, color: AppColors.accentGold, size: 12),
                        Text(' ${product.rating}', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '₹${product.price.toStringAsFixed(0)}',
                    style: GoogleFonts.dmSans(
                      color: AppColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (product.originalPrice != null)
                    Text(
                      '₹${product.originalPrice!.toStringAsFixed(0)}',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 11,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: AppColors.divider),
          const SizedBox(height: 10),
          Row(
            children: [
              _StockIndicator(stock: product.stock),
              const Spacer(),
              Switch(
                value: product.isActive,
                onChanged: (_) => onToggle(),
                activeColor: AppColors.success,
                inactiveThumbColor: AppColors.textMuted,
              ),
              IconButton(
                onPressed: onEdit,
                icon: Icon(Icons.edit_outlined, color: AppColors.info, size: 20),
                visualDensity: VisualDensity.compact,
              ),
              IconButton(
                onPressed: onDelete,
                icon: Icon(Icons.delete_outline, color: AppColors.error, size: 20),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StockIndicator extends StatelessWidget {
  final int stock;
  const _StockIndicator({required this.stock});

  Color get color {
    if (stock < 5) return AppColors.error;
    if (stock < 10) return AppColors.warning;
    return AppColors.success;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          'Stock: $stock',
          style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
