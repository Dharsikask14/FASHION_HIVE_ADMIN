// ─── PRODUCT MODEL ────────────────────────────────────────────────────────────
class Product {
  String id;
  String name;
  String category;
  String subcategory;
  double price;
  double? originalPrice;
  int stock;
  String imageUrl;
  double rating;
  int reviews;
  bool isActive;
  List<String> sizes;
  List<String> colors;
  String description;
  String brand;
  DateTime createdAt;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.subcategory,
    required this.price,
    this.originalPrice,
    required this.stock,
    required this.imageUrl,
    this.rating = 4.5,
    this.reviews = 0,
    this.isActive = true,
    this.sizes = const [],
    this.colors = const [],
    this.description = '',
    this.brand = '',
    required this.createdAt,
  });
}

// ─── ORDER MODEL ──────────────────────────────────────────────────────────────
class Order {
  String id;
  String customerId;
  String customerName;
  String customerEmail;
  List<OrderItem> items;
  double total;
  String status;
  String paymentStatus;
  String address;
  DateTime createdAt;
  String? trackingId;

  Order({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.customerEmail,
    required this.items,
    required this.total,
    required this.status,
    required this.paymentStatus,
    required this.address,
    required this.createdAt,
    this.trackingId,
  });
}

class OrderItem {
  String productId;
  String productName;
  int quantity;
  double price;
  String size;
  String color;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.size,
    required this.color,
  });
}

// ─── USER MODEL ───────────────────────────────────────────────────────────────
class AppUser {
  String id;
  String name;
  String email;
  String phone;
  String status; // active, inactive, blocked
  String segment; // frequent, new, inactive
  int totalOrders;
  double totalSpent;
  DateTime joinDate;
  String? avatarUrl;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.status,
    required this.segment,
    required this.totalOrders,
    required this.totalSpent,
    required this.joinDate,
    this.avatarUrl,
  });
}

// ─── COUPON MODEL ─────────────────────────────────────────────────────────────
class Coupon {
  String id;
  String code;
  String type; // percentage, flat
  double discount;
  double minOrderValue;
  DateTime expiryDate;
  bool isActive;
  int usageCount;
  int maxUsage;

  Coupon({
    required this.id,
    required this.code,
    required this.type,
    required this.discount,
    required this.minOrderValue,
    required this.expiryDate,
    required this.isActive,
    required this.usageCount,
    required this.maxUsage,
  });
}

// ─── DUMMY DATA ────────────────────────────────────────────────────────────────
class DummyData {
  static List<Product> products = [
    Product(id: 'P001', name: 'Floral Wrap Dress', category: 'Dresses', subcategory: 'Casual', price: 2499, originalPrice: 3499, stock: 45, imageUrl: '', rating: 4.7, reviews: 128, sizes: ['XS','S','M','L','XL'], colors: ['Rose','White','Navy'], brand: 'Zara Style', createdAt: DateTime(2024,1,10), description: 'Elegant floral wrap dress perfect for summer'),
    Product(id: 'P002', name: 'Slim Fit Jeans', category: 'Jeans', subcategory: 'Casual', price: 1799, originalPrice: 2499, stock: 8, imageUrl: '', rating: 4.5, reviews: 89, sizes: ['28','30','32','34','36'], colors: ['Blue','Black','Grey'], brand: 'Levi\'s Co', createdAt: DateTime(2024,1,15), description: 'Classic slim fit jeans with stretch fabric'),
    Product(id: 'P003', name: 'Silk Blazer', category: 'Tops', subcategory: 'Formal', price: 3999, stock: 23, imageUrl: '', rating: 4.8, reviews: 67, sizes: ['S','M','L','XL'], colors: ['Black','Cream','Burgundy'], brand: 'Elegance', createdAt: DateTime(2024,2,1), description: 'Premium silk blazer for formal occasions'),
    Product(id: 'P004', name: 'Boho Maxi Skirt', category: 'Skirts', subcategory: 'Casual', price: 1599, originalPrice: 2199, stock: 3, imageUrl: '', rating: 4.3, reviews: 44, sizes: ['XS','S','M','L'], colors: ['Terracotta','Olive','Mustard'], brand: 'Bohemia', createdAt: DateTime(2024,2,10), description: 'Free-spirited maxi skirt with earthy tones'),
    Product(id: 'P005', name: 'Crop Top Set', category: 'Tops', subcategory: 'Casual', price: 999, stock: 62, imageUrl: '', rating: 4.6, reviews: 210, sizes: ['XS','S','M','L'], colors: ['White','Pink','Black'], brand: 'Trendy', createdAt: DateTime(2024,2,20), description: 'Trendy crop top set for everyday wear'),
    Product(id: 'P006', name: 'Pleated Trousers', category: 'Pants', subcategory: 'Formal', price: 2199, stock: 31, imageUrl: '', rating: 4.4, reviews: 55, sizes: ['28','30','32','34'], colors: ['Grey','Black','Beige'], brand: 'ClassicFit', createdAt: DateTime(2024,3,1), description: 'Elegant pleated trousers for office wear'),
  ];

  static List<Order> orders = [
    Order(id: 'ORD-001', customerId: 'U001', customerName: 'Dharsika', customerEmail: 'dharsika@email.com', items: [OrderItem(productId: 'P001', productName: 'Kanjivaram Silk Saree', quantity: 1, price: 4999, size: 'Free', color: 'Red')], total: 4999, status: 'Delivered', paymentStatus: 'Paid', address: '12, Anna Nagar, Coimbatore', createdAt: DateTime(2024,3,10), trackingId: 'TRK123456'),
    Order(id: 'ORD-002', customerId: 'U002', customerName: 'Sedhu', customerEmail: 'sedhu@email.com', items: [OrderItem(productId: 'P002', productName: 'Banarasi Silk Saree', quantity: 1, price: 3799, size: 'Free', color: 'Blue')], total: 3799, status: 'Processing', paymentStatus: 'Paid', address: '5, RS Puram, Coimbatore', createdAt: DateTime(2024,3,11)),
    Order(id: 'ORD-003', customerId: 'U003', customerName: 'Nandha', customerEmail: 'nandha@email.com', items: [OrderItem(productId: 'P003', productName: 'Cotton Chudithar Set', quantity: 2, price: 1299, size: 'M', color: 'Green')], total: 2598, status: 'Pending', paymentStatus: 'Pending', address: '8, Gandhipuram, Coimbatore', createdAt: DateTime(2024,3,12)),
    Order(id: 'ORD-004', customerId: 'U004', customerName: 'Priya', customerEmail: 'priya@email.com', items: [OrderItem(productId: 'P004', productName: 'Pattu Pavadai', quantity: 1, price: 2199, size: 'S', color: 'Pink')], total: 2199, status: 'Cancelled', paymentStatus: 'Refunded', address: '3, Saibaba Colony, Coimbatore', createdAt: DateTime(2024,3,13)),
    Order(id: 'ORD-005', customerId: 'U005', customerName: 'Keerthana', customerEmail: 'keerthana@email.com', items: [OrderItem(productId: 'P005', productName: 'Silk Dhoti Set', quantity: 1, price: 1899, size: 'L', color: 'Cream')], total: 1899, status: 'Delivered', paymentStatus: 'Paid', address: '22, Peelamedu, Coimbatore', createdAt: DateTime(2024,3,14)),
    Order(id: 'ORD-006', customerId: 'U006', customerName: 'Subha', customerEmail: 'subha@email.com', items: [OrderItem(productId: 'P006', productName: 'Mysore Silk Saree', quantity: 1, price: 3599, size: 'Free', color: 'Purple')], total: 3599, status: 'Processing', paymentStatus: 'Paid', address: '14, Singanallur, Coimbatore', createdAt: DateTime(2024,3,15)),
  ];

  static List<AppUser> users = [
    AppUser(id: 'U001', name: 'Dharsika', email: 'dharsika@email.com', phone: '+91 9876543210', status: 'active', segment: 'frequent', totalOrders: 18, totalSpent: 45820, joinDate: DateTime(2023,1,15)),
    AppUser(id: 'U002', name: 'Sedhu', email: 'sedhu@email.com', phone: '+91 9123456789', status: 'active', segment: 'frequent', totalOrders: 12, totalSpent: 28600, joinDate: DateTime(2023,3,20)),
    AppUser(id: 'U003', name: 'Nandha', email: 'nandha@email.com', phone: '+91 9871234560', status: 'active', segment: 'new', totalOrders: 2, totalSpent: 6200, joinDate: DateTime(2024,2,1)),
    AppUser(id: 'U004', name: 'Priya', email: 'priya@email.com', phone: '+91 9654321870', status: 'inactive', segment: 'inactive', totalOrders: 5, totalSpent: 11200, joinDate: DateTime(2023,6,10)),
    AppUser(id: 'U005', name: 'Keerthana', email: 'keerthana@email.com', phone: '+91 9112345678', status: 'active', segment: 'frequent', totalOrders: 22, totalSpent: 62400, joinDate: DateTime(2022,11,5)),
    AppUser(id: 'U006', name: 'Subha', email: 'subha@email.com', phone: '+91 9345678901', status: 'blocked', segment: 'inactive', totalOrders: 1, totalSpent: 2199, joinDate: DateTime(2024,1,20)),
  ];

  static List<Coupon> coupons = [
    Coupon(id: 'C001', code: 'HIVE20', type: 'percentage', discount: 20, minOrderValue: 1000, expiryDate: DateTime(2024,6,30), isActive: true, usageCount: 145, maxUsage: 500),
    Coupon(id: 'C002', code: 'FLAT500', type: 'flat', discount: 500, minOrderValue: 2000, expiryDate: DateTime(2024,4,30), isActive: true, usageCount: 67, maxUsage: 200),
    Coupon(id: 'C003', code: 'SUMMER30', type: 'percentage', discount: 30, minOrderValue: 1500, expiryDate: DateTime(2024,5,31), isActive: false, usageCount: 89, maxUsage: 300),
    Coupon(id: 'C004', code: 'NEWUSER10', type: 'percentage', discount: 10, minOrderValue: 500, expiryDate: DateTime(2024,12,31), isActive: true, usageCount: 234, maxUsage: 1000),
  ];

  static List<Map<String, dynamic>> salesData = [
    {'month': 'Aug', 'sales': 45000, 'orders': 18},
    {'month': 'Sep', 'sales': 52000, 'orders': 22},
    {'month': 'Oct', 'sales': 48000, 'orders': 20},
    {'month': 'Nov', 'sales': 71000, 'orders': 31},
    {'month': 'Dec', 'sales': 95000, 'orders': 45},
    {'month': 'Jan', 'sales': 68000, 'orders': 28},
    {'month': 'Feb', 'sales': 82000, 'orders': 36},
    {'month': 'Mar', 'sales': 91000, 'orders': 42},
  ];

  static List<Map<String, dynamic>> categoryData = [
    {'name': 'Dresses', 'value': 35, 'color': 0xFFE94560},
    {'name': 'Jeans', 'value': 25, 'color': 0xFF4FC3F7},
    {'name': 'Tops', 'value': 20, 'color': 0xFFFFD700},
    {'name': 'Skirts', 'value': 12, 'color': 0xFF00E5A0},
    {'name': 'Others', 'value': 8, 'color': 0xFFFF6B9D},
  ];
}
