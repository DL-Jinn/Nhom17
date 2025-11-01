// lib/screens/home_screen.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../widgets/product_card.dart';
import '../widgets/simple_carousel.dart';
import '../models/product.dart';
import '../screens/product_detail_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/category_screen.dart';
import '../data/products_seed.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Product> _allProducts = kSeedProducts;
  late List<Product> _filtered;
  final _searchCtl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filtered = List<Product>.from(_allProducts);
  }

  @override
  void dispose() {
    _searchCtl.dispose();
    super.dispose();
  }

  // Đơn giản hoá: chỉ lower-case cho chắc ăn; khi ổn có thể đổi sang bỏ dấu
  String _norm(String s) => s.toLowerCase();

  void _applySearch() {
    final q = _norm(_searchCtl.text.trim());
    setState(() {
      if (q.isEmpty) {
        _filtered = List<Product>.from(_allProducts);
      } else {
        _filtered = _allProducts.where((p) {
          final name = _norm(p.name);
          final cat  = _norm(categoryLabel(p.category));
          return name.contains(q) || cat.contains(q);
        }).toList();
      }
    });
  }

  void _openCategory(Category cat) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryScreen(category: cat, allProducts: _allProducts),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),
      appBar: AppBar(
  elevation: 0,
  flexibleSpace: Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFF4A90E2), Color(0xFF7B61FF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
  ),
  title: const Text(
    "Laptop Shop",
    style: TextStyle(
      fontWeight: FontWeight.bold,
      letterSpacing: 1,
      color: Colors.white,
    ),
  ),
  centerTitle: true,
  actions: [
    // 🛒 Nút giỏ hàng
    Stack(
      children: [
        IconButton(
          icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            );
          },
        ),
        const Positioned(
          right: 8,
          top: 8,
          child: SizedBox(
            height: 10,
            width: 10,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.redAccent,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ],
    ),

    // 🚪 Nút đăng xuất
    IconButton(
      tooltip: 'Đăng xuất',
      onPressed: () async {
        await FirebaseAuth.instance.signOut();
        // ✅ AuthGate sẽ tự điều hướng về LoginScreen
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Đã đăng xuất"),
              duration: Duration(seconds: 1),
            ),
          );
        }
      },
      icon: const Icon(Icons.logout, color: Colors.white),
    ),
  ],
),

      
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔎 Tìm kiếm
            Material(
              elevation: 5,
              borderRadius: BorderRadius.circular(30),
              shadowColor: Colors.black.withOpacity(0.1),
              child: TextField(
                controller: _searchCtl,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: "🔍  Tìm kiếm laptop (tên hoặc danh mục)...",
                  hintStyle: TextStyle(color: Colors.grey[500]),
                  // Bấm kính lúp → lọc
                  prefixIcon: IconButton(
                    icon: const Icon(Icons.search, color: Color(0xFF4A90E2)),
                    onPressed: _applySearch,
                  ),
                  // Xoá nhanh & reset
                  suffixIcon: (_searchCtl.text.isEmpty)
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            _searchCtl.clear();
                            _applySearch();
                            setState(() {}); // cập nhật lại suffixIcon
                          },
                        ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (_) => setState(() {}),  // để cập nhật suffixIcon
                onSubmitted: (_) => _applySearch(), // Enter cũng tìm
              ),
            ),
            const SizedBox(height: 12),

            // Hiển thị số lượng kết quả để dễ kiểm tra
            Text(
              "Đang hiển thị: ${_filtered.length} sản phẩm",
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),

            const SizedBox(height: 20),

            // Banner slider (shared SimpleCarousel)
            SimpleCarousel(
              itemCount: _allProducts.length,
              height: 220,
              itemBuilder: (context, index) {
                final product = _allProducts[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(product.image, fit: BoxFit.cover),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Colors.transparent, Colors.black.withOpacity(0.5)],
                              ),
                            ),
                          ),
                          Positioned(
                            left: 16,
                            bottom: 16,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(product.name,
                                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text('\$${product.price.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white70)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 25),

            // Danh mục nổi bật
            const Text("💻 Danh mục nổi bật",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF333333))),
            const SizedBox(height: 12),

            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildCategory("Gaming", Icons.sports_esports,
                      const [Color(0xFF7B61FF), Color(0xFF957DFF)], () => _openCategory(Category.gaming)),
                  _buildCategory("Văn phòng", Icons.work_outline,
                      const [Color(0xFF42A5F5), Color(0xFF64B5F6)], () => _openCategory(Category.office)),
                  _buildCategory("Đồ họa", Icons.design_services,
                      const [Color(0xFFFFB74D), Color(0xFFFFA726)], () => _openCategory(Category.design)),
                  _buildCategory("Học tập", Icons.school,
                      const [Color(0xFF26C6DA), Color(0xFF4DD0E1)], () => _openCategory(Category.study)),
                  _buildCategory("Cao cấp", Icons.star_outline,
                      const [Color(0xFFFFD54F), Color(0xFFFFB300)], () => _openCategory(Category.premium)),
                ],
              ),
            ),
            const SizedBox(height: 25),

            const Text("🔥 Sản phẩm nổi bật",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF333333))),
            const SizedBox(height: 12),

            // Danh sách sản phẩm (đã lọc)
            if (_filtered.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text("Không tìm thấy sản phẩm phù hợp"),
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _filtered.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) => ProductCard(product: _filtered[index]),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategory(
    String title,
    IconData icon,
    List<Color> gradientColors,
    VoidCallback onTap,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        width: 100,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradientColors, begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: gradientColors.first.withOpacity(0.25), blurRadius: 8, offset: const Offset(2, 3)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 34, color: Colors.white),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
