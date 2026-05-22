import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';

// --- MOCK PRODUCT MODEL ---
class PharmacyProduct {
  final String id;
  final String name;
  final String brand;
  final double basePrice;
  final String rating;
  final String reviews;
  final List<String> sizes;
  final Color themeColor;
  final String subtitle;

  const PharmacyProduct({
    required this.id,
    required this.name,
    required this.brand,
    required this.basePrice,
    required this.rating,
    required this.reviews,
    required this.sizes,
    required this.themeColor,
    required this.subtitle,
  });
}

// --- CART ITEM MODEL ---
class CartItem {
  final PharmacyProduct product;
  final String selectedSize;
  int quantity;

  CartItem({
    required this.product,
    required this.selectedSize,
    required this.quantity,
  });

  double get price {
    // Basic price scaling based on size
    if (selectedSize.contains("120") || selectedSize.contains("Large")) {
      return product.basePrice;
    } else if (selectedSize.contains("60") || selectedSize.contains("Medium")) {
      return product.basePrice * 0.65;
    }
    return product.basePrice;
  }
}

class PharmacyOffersPage extends StatefulWidget {
  const PharmacyOffersPage({super.key});

  @override
  State<PharmacyOffersPage> createState() => _PharmacyOffersPageState();
}

class _PharmacyOffersPageState extends State<PharmacyOffersPage> {
  // Navigation & View States
  String _currentView = 'home'; // 'home' | 'details' | 'cart'
  int _bottomNavIndex = 0; // 0: Home, 1: Cart, 2: Wishlist, 3: Chat, 4: Profile
  
  // Selected Product for Details View
  late PharmacyProduct _selectedProduct;

  // Cart State Management
  final List<CartItem> _cartItems = [];

  // Favorites Set (for wishlist)
  final Set<String> _favorites = {};

  // Mock Products Database
  final List<PharmacyProduct> _products = [
    const PharmacyProduct(
      id: 'liver_cleanse',
      name: 'Liver Cleanse Detox & Repair',
      brand: 'SAN Pharma',
      basePrice: 18.99,
      rating: '4.8',
      reviews: '2.2k',
      sizes: ['120 Count (Pack of 1)', '60 Count (Pack of 1)', '240 Count (Pack of 2)'],
      themeColor: Color(0xFFD32F2F), // Red lid
      subtitle: 'Liver Support Formula',
    ),
    const PharmacyProduct(
      id: 'daytime_cold',
      name: 'Non-Drowsy Cold & Flu Relief',
      brand: 'Puregen Labs',
      basePrice: 21.99,
      rating: '4.7',
      reviews: '1.8k',
      sizes: ['50 Count', '100 Count'],
      themeColor: Color(0xFFFBC02D), // Yellow lid
      subtitle: 'Daytime Relief Formula',
    ),
    const PharmacyProduct(
      id: 'mens_multivitamin',
      name: 'Men\'s Energy Multivitamins',
      brand: '21st Century Store',
      basePrice: 24.99,
      rating: '4.9',
      reviews: '3.1k',
      sizes: ['65 count', '120 count'],
      themeColor: Color(0xFF1976D2), // Blue lid
      subtitle: 'Wellify! Active Daily',
    ),
    const PharmacyProduct(
      id: 'vegeterian_supplement',
      name: 'Vegetarian Dietary Supplement',
      brand: 'Solgar Wellness',
      basePrice: 16.99,
      rating: '4.6',
      reviews: '980',
      sizes: ['90 Veggie Caps', '180 Veggie Caps'],
      themeColor: Color(0xFF388E3C), // Green lid
      subtitle: 'Plant-Based Support',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedProduct = _products[0];
    
    // Add default items to cart to match Mockup 3
    _cartItems.add(CartItem(product: _products[0], selectedSize: '120 count', quantity: 1));
    _cartItems.add(CartItem(product: _products[1], selectedSize: 'Size: 50 count', quantity: 1));
    _cartItems.add(CartItem(product: _products[2], selectedSize: 'Size: 65 count', quantity: 1));
  }

  // --- ACTIONS ---
  void _addToCart(PharmacyProduct product, String size, int qty) {
    final existingIndex = _cartItems.indexWhere(
      (item) => item.product.id == product.id && item.selectedSize == size,
    );

    setState(() {
      if (existingIndex >= 0) {
        _cartItems[existingIndex].quantity += qty;
      } else {
        _cartItems.add(CartItem(product: product, selectedSize: size, quantity: qty));
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${product.name} to cart!'),
        backgroundColor: const Color(0xFF4A68FF),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _updateCartQty(int index, int delta) {
    setState(() {
      _cartItems[index].quantity += delta;
      if (_cartItems[index].quantity <= 0) {
        _cartItems.removeAt(index);
      }
    });
  }

  void _toggleFavorite(String productId) {
    setState(() {
      if (_favorites.contains(productId)) {
        _favorites.remove(productId);
      } else {
        _favorites.add(productId);
      }
    });
  }

  double get _subtotal {
    return _cartItems.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  }

  double get _total {
    if (_cartItems.isEmpty) return 0.0;
    return _subtotal + 10.00; // Subtotal + $10 shipping & tax
  }

  @override
  Widget build(BuildContext context) {
    // Force LTR text direction so the English storefront matches the screenshots exactly
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F8FB),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: _buildCurrentView(),
                ),
              ),
              if (_currentView != 'details') _buildBottomNavigation(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentView() {
    switch (_currentView) {
      case 'home':
        return _buildHomeView();
      case 'details':
        return _buildDetailsView();
      case 'cart':
        return _buildCartView();
      default:
        return _buildHomeView();
    }
  }

  // ==========================================
  // VIEW 1: HOME STOREFRONT SCREEN
  // ==========================================
  Widget _buildHomeView() {
    return SingleChildScrollView(
      key: const ValueKey('home_view'),
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),
          // Top Search & Scanner & Cart Header
          _buildHomeHeader(),
          SizedBox(height: 20.h),
          // Promo Banner
          _buildPromoBanner(),
          SizedBox(height: 24.h),
          // Categories Section
          _buildCategoriesSection(),
          SizedBox(height: 24.h),
          // Bestseller Products
          _buildBestsellerSection(),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  Widget _buildHomeHeader() {
    return Row(
      children: [
        // Back/Menu icon button resembling scanner
        Container(
          height: 46.h,
          width: 46.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(LucideIcons.qrCode, color: Colors.black87),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Simulating Barcode Scanner...')),
              );
            },
          ),
        ),
        SizedBox(width: 12.w),
        // Search Input
        Expanded(
          child: Container(
            height: 46.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search medicine',
                hintStyle: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 14.sp,
                ),
                prefixIcon: Icon(LucideIcons.search, color: Colors.grey.shade400, size: 20.sp),
                suffixIcon: Icon(LucideIcons.camera, color: Colors.grey.shade400, size: 20.sp),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        // Cart Icon with Badge
        Stack(
          children: [
            Container(
              height: 46.h,
              width: 46.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: IconButton(
                icon: const Icon(LucideIcons.shoppingCart, color: Colors.black87),
                onPressed: () {
                  setState(() {
                    _currentView = 'cart';
                    _bottomNavIndex = 1;
                  });
                },
              ),
            ),
            if (_cartItems.isNotEmpty)
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Color(0xFF4A68FF),
                    shape: BoxShape.circle,
                  ),
                  constraints: BoxConstraints(
                    minWidth: 16.w,
                    minHeight: 16.w,
                  ),
                  child: Text(
                    '${_cartItems.fold<int>(0, (sum, i) => sum + i.quantity)}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      width: double.infinity,
      height: 140.h,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6F98F6), Color(0xFF4A68FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Stack(
          children: [
            // Graphical details
            Positioned(
              right: -20.w,
              bottom: -20.h,
              child: CircleAvatar(
                radius: 80.r,
                backgroundColor: Colors.white.withValues(alpha: 0.06),
              ),
            ),
            Positioned(
              right: 15.w,
              top: 15.h,
              bottom: 15.h,
              width: 110.w,
              child: _buildBannerIllustration(),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '15% OFF',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Medicine at Your Doorstep',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Instantly detail the bestseller
                      setState(() {
                        _selectedProduct = _products[0];
                        _currentView = 'details';
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF4A68FF),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0),
                      minimumSize: Size(85.w, 28.h),
                    ),
                    child: Text(
                      'Shop Now',
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBannerIllustration() {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Courier vector simulation
        Positioned(
          bottom: 0,
          child: Container(
            width: 70.w,
            height: 90.h,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.vertical(top: Radius.circular(35.r)),
            ),
          ),
        ),
        // Courier body (blue shirt)
        Positioned(
          bottom: 0,
          child: Column(
            children: [
              Container(
                width: 45.w,
                height: 45.h,
                decoration: const BoxDecoration(
                  color: Color(0xFF2B4CBE),
                  shape: BoxShape.circle,
                ),
                child: const Icon(LucideIcons.user, color: Colors.white, size: 28),
              ),
              SizedBox(height: 2.h),
              // Packages box
              Container(
                width: 48.w,
                height: 28.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5A65D),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                alignment: Alignment.center,
                child: Container(
                  width: 40.w,
                  height: 2.h,
                  color: const Color(0xFFC78438),
                ),
              ),
            ],
          ),
        ),
        // Active tick badge
        Positioned(
          top: 15.h,
          left: 10.w,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Color(0xFF6FCF97),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.check_rounded, color: Colors.white, size: 10.sp),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesSection() {
    final categories = [
      {'name': 'Medicines', 'icon': LucideIcons.pill, 'color': const Color(0xFFE8F5E9)},
      {'name': 'Supplements', 'icon': LucideIcons.leaf, 'color': const Color(0xFFFFF3E0)},
      {'name': 'Health Devices', 'icon': LucideIcons.activity, 'color': const Color(0xFFE3F2FD)},
      {'name': 'Personal Care', 'icon': LucideIcons.sparkles, 'color': const Color(0xFFFCE4EC)},
    ];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Categories',
              style: TextStyle(
                color: const Color(0xFF1D2939),
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'See All',
                style: TextStyle(
                  color: const Color(0xFF4A68FF),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        SizedBox(
          height: 88.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final cat = categories[index];
              return Container(
                margin: EdgeInsets.only(right: 18.w),
                child: Column(
                  children: [
                    Container(
                      height: 54.h,
                      width: 54.h,
                      decoration: BoxDecoration(
                        color: cat['color'] as Color,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        cat['icon'] as IconData,
                        color: Colors.black87,
                        size: 22.sp,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      cat['name'] as String,
                      style: TextStyle(
                        color: const Color(0xFF667085),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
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

  Widget _buildBestsellerSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Bestseller Products',
              style: TextStyle(
                color: const Color(0xFF1D2939),
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'See All',
                style: TextStyle(
                  color: const Color(0xFF4A68FF),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.70,
            crossAxisSpacing: 14.w,
            mainAxisSpacing: 14.h,
          ),
          itemCount: _products.length,
          itemBuilder: (context, index) {
            final product = _products[index];
            return _buildProductCard(product);
          },
        ),
      ],
    );
  }

  Widget _buildProductCard(PharmacyProduct product) {
    final isFav = _favorites.contains(product.id);
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedProduct = product;
          _currentView = 'details';
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Body Content
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Beautiful Visual Bottle Graphic in Center
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      alignment: Alignment.center,
                      child: Hero(
                        tag: 'product_bottle_${product.id}',
                        child: _buildBottleIllustration(product, size: 70.h),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  // Rating
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 12),
                      SizedBox(width: 2.w),
                      Text(
                        product.rating,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        ' (${product.reviews})',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 9.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  // Name
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: const Color(0xFF1D2939),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Brand
                  Text(
                    product.brand,
                    style: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 10.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  // Price and Add button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${product.basePrice.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: const Color(0xFF4A68FF),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      // Elegant Mini Plus Button
                      GestureDetector(
                        onTap: () => _addToCart(product, product.sizes[0], 1),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Color(0xFF4A68FF),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 14.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Favorite absolute button
            Positioned(
              top: 8.h,
              right: 8.w,
              child: GestureDetector(
                onTap: () => _toggleFavorite(product.id),
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : Colors.grey.shade400,
                    size: 16.sp,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper bottle illustration representing the supplement bottle in vector
  Widget _buildBottleIllustration(PharmacyProduct product, {required double size}) {
    return Container(
      height: size,
      width: size * 0.7,
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          // Shadows
          Positioned(
            bottom: 0,
            child: Container(
              height: size * 0.1,
              width: size * 0.55,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.all(Radius.circular(10.r)),
              ),
            ),
          ),
          // Main glass bottle shape
          Container(
            height: size * 0.9,
            width: size * 0.6,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(12.r)),
              border: Border.all(color: Colors.grey.shade200, width: 1.5),
            ),
            alignment: Alignment.center,
            child: Column(
              children: [
                SizedBox(height: size * 0.2),
                // Inner label with text simulation
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: product.themeColor.withValues(alpha: 0.1), width: 1),
                      borderRadius: BorderRadius.all(Radius.circular(4.r)),
                    ),
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          product.brand.split(' ')[0].toUpperCase(),
                          style: TextStyle(
                            fontSize: (size * 0.08).sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                          decoration: BoxDecoration(
                            color: product.themeColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: Text(
                            product.id == 'liver_cleanse' ? 'LIVER' : 'DAILY',
                            style: TextStyle(
                              fontSize: (size * 0.07).sp,
                              fontWeight: FontWeight.w900,
                              color: product.themeColor,
                            ),
                          ),
                        ),
                        SizedBox(height: 2.h),
                        // Micro green line for visual detail
                        Container(
                          width: size * 0.35,
                          height: 2,
                          color: const Color(0xFF6FCF97),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Lid container
          Positioned(
            top: 0,
            child: Container(
              height: size * 0.18,
              width: size * 0.42,
              decoration: BoxDecoration(
                color: product.themeColor,
                borderRadius: BorderRadius.all(Radius.circular(3.r)),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1)),
                ],
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  5,
                  (index) => Container(
                    width: 1.5.w,
                    height: size * 0.12,
                    color: Colors.white24,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // VIEW 2: PRODUCT DETAILS SCREEN
  // ==========================================
  Widget _buildDetailsView() {
    final isFav = _favorites.contains(_selectedProduct.id);
    String activeSize = _selectedProduct.sizes[0];
    
    // Check if item is already in cart to display quantity
    final cartIndex = _cartItems.indexWhere(
      (item) => item.product.id == _selectedProduct.id,
    );
    int currentQty = cartIndex >= 0 ? _cartItems[cartIndex].quantity : 0;

    return SingleChildScrollView(
      key: const ValueKey('details_view'),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Details Header / Toolbar
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Back button
                _buildDetailsCircularButton(
                  icon: Icons.chevron_left_rounded,
                  onPressed: () {
                    setState(() {
                      _currentView = 'home';
                    });
                  },
                ),
                // Fav & Share
                Row(
                  children: [
                    _buildDetailsCircularButton(
                      icon: isFav ? Icons.favorite : Icons.favorite_border,
                      iconColor: isFav ? Colors.red : Colors.black87,
                      onPressed: () => _toggleFavorite(_selectedProduct.id),
                    ),
                    SizedBox(width: 12.w),
                    _buildDetailsCircularButton(
                      icon: LucideIcons.share2,
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Big product illustration
          Center(
            child: Column(
              children: [
                Container(
                  height: 200.h,
                  width: 200.h,
                  alignment: Alignment.center,
                  child: Hero(
                    tag: 'product_bottle_${_selectedProduct.id}',
                    child: _buildBottleIllustration(_selectedProduct, size: 180.h),
                  ),
                ),
                SizedBox(height: 16.h),
                // Dots indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                    (index) => Container(
                      margin: EdgeInsets.symmetric(horizontal: 3.w),
                      height: 6.h,
                      width: index == 2 ? 14.w : 6.h,
                      decoration: BoxDecoration(
                        color: index == 2 ? const Color(0xFF4A68FF) : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 24.h),
          
          // Info Body container
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 15,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Name
                Text(
                  _selectedProduct.name,
                  style: TextStyle(
                    color: const Color(0xFF1D2939),
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6.h),
                
                // Brand and Rating Info
                Row(
                  children: [
                    Text(
                      'Visit ',
                      style: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 12.sp,
                      ),
                    ),
                    Text(
                      _selectedProduct.brand,
                      style: TextStyle(
                        color: const Color(0xFF4A68FF),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 14.w),
                    const Icon(Icons.star, color: Colors.amber, size: 14),
                    SizedBox(width: 3.w),
                    Text(
                      _selectedProduct.rating,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      ' (${_selectedProduct.reviews}) >',
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 11.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 18.h),
                
                // Price Line
                Row(
                  children: [
                    Text(
                      'Price ',
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 14.sp,
                      ),
                    ),
                    Text(
                      '\$${_selectedProduct.basePrice.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: const Color(0xFF1D2939),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      '/pack',
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                
                // Dropdown size selector
                Container(
                  height: 48.h,
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.grey.shade200, width: 1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        activeSize,
                        style: TextStyle(
                          color: const Color(0xFF1D2939),
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade500),
                    ],
                  ),
                ),
                SizedBox(height: 24.h),
                
                // Quantity adjuster and Add to Cart Row
                Row(
                  children: [
                    // Adjuster Box
                    Container(
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: Colors.grey.shade200, width: 1),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            icon: Icon(
                              currentQty <= 1 ? LucideIcons.trash2 : LucideIcons.minus,
                              color: Colors.grey.shade600,
                              size: 18.sp,
                            ),
                            onPressed: () {
                              if (cartIndex >= 0) {
                                _updateCartQty(cartIndex, -1);
                              }
                            },
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            child: Text(
                              '$currentQty',
                              style: TextStyle(
                                color: Colors.black87,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(LucideIcons.plus, color: Colors.grey.shade600, size: 18.sp),
                            onPressed: () {
                              if (cartIndex >= 0) {
                                _updateCartQty(cartIndex, 1);
                              } else {
                                _addToCart(_selectedProduct, activeSize, 1);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 14.w),
                    // Big Add to Cart Button
                    Expanded(
                      child: SizedBox(
                        height: 48.h,
                        child: ElevatedButton(
                          onPressed: () => _addToCart(_selectedProduct, activeSize, 1),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4A68FF),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'Add to Cart',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 28.h),
                
                // Similar Supplements horizontal scroll
                _buildSimilarSupplementsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsCircularButton({
    required IconData icon,
    Color? iconColor,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 40.h,
      width: 40.h,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: iconColor ?? Colors.black87, size: 20.sp),
        padding: EdgeInsets.zero,
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildSimilarSupplementsSection() {
    final list = _products.where((p) => p.id != _selectedProduct.id).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Similar Supplement',
          style: TextStyle(
            color: const Color(0xFF1D2939),
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 104.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final prod = list[index];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedProduct = prod;
                  });
                },
                child: Container(
                  width: 200.w,
                  margin: EdgeInsets.only(right: 14.w),
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.grey.shade100, width: 1),
                  ),
                  child: Row(
                    children: [
                      // Mini illustration
                      Container(
                        height: 48.h,
                        width: 42.w,
                        alignment: Alignment.center,
                        child: _buildBottleIllustration(prod, size: 40.h),
                      ),
                      SizedBox(width: 8.w),
                      // Text Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              prod.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: const Color(0xFF1D2939),
                                fontSize: 11.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              prod.brand,
                              style: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: 9.sp,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              '\$${prod.basePrice.toStringAsFixed(2)}',
                              style: TextStyle(
                                color: const Color(0xFF4A68FF),
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ==========================================
  // VIEW 3: CART / CHECKOUT PAGE
  // ==========================================
  Widget _buildCartView() {
    return Container(
      key: const ValueKey('cart_view'),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          SizedBox(height: 16.h),
          // Cart Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDetailsCircularButton(
                icon: Icons.chevron_left_rounded,
                onPressed: () {
                  setState(() {
                    _currentView = 'home';
                    _bottomNavIndex = 0;
                  });
                },
              ),
              Text(
                'Cart',
                style: TextStyle(
                  color: const Color(0xFF1D2939),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  _buildDetailsCircularButton(
                    icon: LucideIcons.trash2,
                    onPressed: () {
                      setState(() {
                        _cartItems.clear();
                      });
                    },
                  ),
                  SizedBox(width: 12.w),
                  _buildDetailsCircularButton(
                    icon: LucideIcons.share2,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
          
          SizedBox(height: 18.h),
          
          // Cart Items List
          Expanded(
            child: _cartItems.isEmpty
                ? _buildEmptyCart()
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: _cartItems.length,
                    itemBuilder: (context, index) {
                      final item = _cartItems[index];
                      return _buildCartItemCard(item, index);
                    },
                  ),
          ),
          
          if (_cartItems.isNotEmpty) ...[
            SizedBox(height: 12.h),
            // Billing Box
            _buildBillingCard(),
            SizedBox(height: 16.h),
            // Checkout button
            SizedBox(
              height: 52.h,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _showCheckoutBottomSheet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A68FF),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Checkout',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ],
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(LucideIcons.shoppingBag, size: 48.sp, color: Colors.grey.shade400),
          ),
          SizedBox(height: 16.h),
          Text(
            'Your Cart is Empty',
            style: TextStyle(
              color: const Color(0xFF1D2939),
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Explore categories and add products!',
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 12.sp,
            ),
          ),
          SizedBox(height: 20.h),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _currentView = 'home';
                _bottomNavIndex = 0;
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4A68FF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
              elevation: 0,
            ),
            child: const Text('Shop Products', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItemCard(CartItem item, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.015),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Medicine bottle graphic
          Container(
            height: 70.h,
            width: 54.w,
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(10.r),
            ),
            alignment: Alignment.center,
            child: _buildBottleIllustration(item.product, size: 60.h),
          ),
          SizedBox(width: 14.w),
          // Info Block
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: const Color(0xFF1D2939),
                    fontSize: 13.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  item.product.brand,
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 10.sp,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  item.selectedSize,
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 10.sp,
                  ),
                ),
                SizedBox(height: 8.h),
                // Price & Quantity line
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${item.price.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: const Color(0xFF1D2939),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    // Quantity adjustments
                    Container(
                      height: 28.h,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(color: Colors.grey.shade200, width: 0.8),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            icon: Icon(LucideIcons.minus, size: 12.sp, color: Colors.grey.shade600),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () => _updateCartQty(index, -1),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6.w),
                            child: Text(
                              '${item.quantity}',
                              style: TextStyle(
                                color: Colors.black87,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(LucideIcons.plus, size: 12.sp, color: Colors.grey.shade600),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () => _updateCartQty(index, 1),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBillingCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Sub Total', style: TextStyle(color: Colors.grey.shade400, fontSize: 13.sp)),
              Text(
                '\$${_subtotal.toStringAsFixed(2)}',
                style: TextStyle(color: const Color(0xFF1D2939), fontSize: 13.sp, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Shipping & Tax', style: TextStyle(color: Colors.grey.shade400, fontSize: 13.sp)),
              Text(
                '\$10.00',
                style: TextStyle(color: const Color(0xFF1D2939), fontSize: 13.sp, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            child: Divider(color: Colors.grey.shade200, height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total', style: TextStyle(color: const Color(0xFF1D2939), fontSize: 14.sp, fontWeight: FontWeight.bold)),
              Text(
                '\$${_total.toStringAsFixed(2)}',
                style: TextStyle(color: const Color(0xFF4A68FF), fontSize: 16.sp, fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Confetti overlay + Thermal digital receipt drawer modal simulation
  void _showCheckoutBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.ltr,
          child: Container(
            margin: EdgeInsets.only(top: 60.h),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
            ),
            child: Stack(
              children: [
                // Confetti particle simulation on background
                Positioned.fill(
                  child: CustomPaint(
                    painter: ConfettiPainter(),
                  ),
                ),
                SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
                  child: Column(
                    children: [
                      // Drag handle
                      Container(
                        width: 40.w,
                        height: 4.h,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      SizedBox(height: 24.h),
                      
                      // Success Ring animation
                      Container(
                        height: 72.h,
                        width: 72.h,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5E9),
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFF81C784), width: 3),
                        ),
                        child: const Icon(
                          Icons.check_circle_rounded,
                          color: Color(0xFF2E7D32),
                          size: 44,
                        ),
                      ),
                      SizedBox(height: 14.h),
                      Text(
                        'Order Confirmed!',
                        style: TextStyle(
                          color: const Color(0xFF1D2939),
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Your healthcare items are on their way.',
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 12.sp,
                        ),
                      ),
                      
                      SizedBox(height: 24.h),
                      
                      // Thermal ESC/POS Receipt details card
                      Container(
                        padding: EdgeInsets.all(20.w),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.03),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              'INWADY WELLNESS PHARMACY',
                              style: TextStyle(
                                color: Colors.grey.shade800,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                            Text(
                              'Order ID: #IW-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                              style: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: 10.sp,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              child: Text(
                                '- - - - - - - - - - - - - - - - - - - -',
                                style: TextStyle(color: Colors.grey.shade300, fontSize: 12.sp),
                              ),
                            ),
                            // List items
                            Column(
                              children: _cartItems.map((item) {
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 8.h),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '${item.product.name} (x${item.quantity})',
                                          style: TextStyle(color: Colors.grey.shade700, fontSize: 11.sp),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Text(
                                        '\$${(item.price * item.quantity).toStringAsFixed(2)}',
                                        style: TextStyle(
                                          color: Colors.grey.shade800,
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              child: Text(
                                '- - - - - - - - - - - - - - - - - - - -',
                                style: TextStyle(color: Colors.grey.shade300, fontSize: 12.sp),
                              ),
                            ),
                            // Totals
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Sub Total', style: TextStyle(color: Colors.grey.shade500, fontSize: 11.sp)),
                                Text('\$${_subtotal.toStringAsFixed(2)}', style: TextStyle(color: Colors.grey.shade700, fontSize: 11.sp)),
                              ],
                            ),
                            SizedBox(height: 6.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Shipping & Tax', style: TextStyle(color: Colors.grey.shade500, fontSize: 11.sp)),
                                Text('\$10.00', style: TextStyle(color: Colors.grey.shade700, fontSize: 11.sp)),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Total Paid', style: TextStyle(color: Colors.grey.shade800, fontSize: 13.sp, fontWeight: FontWeight.bold)),
                                Text(
                                  '\$${_total.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    color: const Color(0xFF4A68FF),
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      
                      SizedBox(height: 30.h),
                      
                      // Dismiss button
                      SizedBox(
                        height: 48.h,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context); // Close sheet
                            setState(() {
                              _cartItems.clear(); // Clear cart after success
                              _currentView = 'home'; // Back home
                              _bottomNavIndex = 0;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: const BorderSide(color: Color(0xFF4A68FF), width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Back to Store',
                            style: TextStyle(
                              color: Color(0xFF4A68FF),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==========================================
  // SHARED: BOTTOM NAVIGATION BAR
  // ==========================================
  Widget _buildBottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _bottomNavIndex,
        onTap: (index) {
          setState(() {
            _bottomNavIndex = index;
            if (index == 0) {
              _currentView = 'home';
            } else if (index == 1) {
              _currentView = 'cart';
            } else {
              // Simulating other empty features
              String label = index == 2
                  ? 'Wishlist'
                  : index == 3
                      ? 'Chat'
                      : 'Profile';
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Tapped $label (Simulated Feature)')),
              );
            }
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF4A68FF),
        unselectedItemColor: Colors.grey.shade400,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(icon: Icon(LucideIcons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(LucideIcons.shoppingCart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(LucideIcons.heart), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(LucideIcons.messageSquare), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(LucideIcons.user), label: 'Profile'),
        ],
      ),
    );
  }
}

// Custom Painter for simple aesthetic confetti background decoration
class ConfettiPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final colors = [
      const Color(0xFF4A68FF),
      const Color(0xFF6FCF97),
      const Color(0xFFF2C94C),
      const Color(0xFFEB5757),
      const Color(0xFFBB6BD9),
    ];
    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 40; i++) {
      final double x = (javaRandom((i + 1) * 17) * 1234 % size.width);
      final double y = (javaRandom((i + 2) * 31) * 5678 % size.height);
      final double radius = (javaRandom((i + 3) * 43) * 10 % 6) + 3;
      final int cIdx = (javaRandom((i + 4) * 73) * 99 % colors.length).toInt();

      paint.color = colors[cIdx].withValues(alpha: 0.5);

      if (i % 3 == 0) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      } else if (i % 3 == 1) {
        canvas.drawRect(Rect.fromLTWH(x, y, radius * 1.5, radius * 0.8), paint);
      } else {
        final path = Path()
          ..moveTo(x, y)
          ..lineTo(x + radius, y - radius)
          ..lineTo(x - radius, y - radius)
          ..close();
        canvas.drawPath(path, paint);
      }
    }
  }

  // Simple deterministic random function for design consistency
  double javaRandom(int seed) {
    var x = seed * 48271 % 2147483647;
    return x / 2147483647.0;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
