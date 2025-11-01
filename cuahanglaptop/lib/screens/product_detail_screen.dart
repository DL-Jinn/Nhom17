// lib/screens/product_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../models/cart_provider.dart';
import '../services/rtdb_service.dart';
import '../widgets/similar_products.dart';
import 'checkout_screen.dart';

class _SpecRow extends StatelessWidget {
  final String title;
  final String value;

  const _SpecRow({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecificationItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _SpecificationItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 24, color: Colors.blue),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết sản phẩm', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4A90E2), Color(0xFF7B61FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hình ảnh sản phẩm
            SizedBox(
              width: double.infinity,
              height: 300,
              child: Image.asset(
                product.image,
                fit: BoxFit.contain,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tên sản phẩm
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Giá sản phẩm
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Danh mục
                  Text(
                    'Danh mục: ${product.category.name}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Mô tả sản phẩm
                  const Text(
                    'Mô tả sản phẩm',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Laptop ${product.name} thuộc dòng máy ${product.category.name.toLowerCase()}, '
                    'là sự lựa chọn hoàn hảo cho người dùng cần một chiếc máy tính có hiệu năng mạnh mẽ '
                    'và đáng tin cậy.\n\n'
                    'Trang bị ${product.processor} cùng ${product.ram} cho khả năng xử lý đa nhiệm mượt mà. '
                    'Màn hình ${product.display} mang đến trải nghiệm hình ảnh sắc nét, sống động.\n\n'
                    'Với card đồ họa ${product.graphics}, máy đáp ứng tốt nhu cầu làm việc đồ họa và giải trí. '
                    'Ổ cứng ${product.storage} cung cấp không gian lưu trữ rộng rãi cho dữ liệu và ứng dụng.',
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Nút xem cấu hình
                  Center(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.info_outline),
                      label: const Text('Xem cấu hình chi tiết'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (context) => DraggableScrollableSheet(
                            initialChildSize: 0.7,
                            minChildSize: 0.5,
                            maxChildSize: 0.9,
                            builder: (_, controller) => Container(
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                              ),
                              padding: const EdgeInsets.all(16),
                              child: ListView(
                                controller: controller,
                                children: [
                                  // Tiêu đề
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Thông số kỹ thuật',
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.close),
                                        onPressed: () => Navigator.pop(context),
                                      ),
                                    ],
                                  ),
                                  const Divider(),
                                  // Chi tiết cấu hình
                                  _SpecificationItem(
                                    icon: Icons.memory,
                                    title: 'CPU',
                                    value: product.processor,
                                  ),
                                  _SpecificationItem(
                                    icon: Icons.memory_outlined,
                                    title: 'RAM',
                                    value: product.ram,
                                  ),
                                  _SpecificationItem(
                                    icon: Icons.storage,
                                    title: 'Ổ cứng',
                                    value: product.storage,
                                  ),
                                  _SpecificationItem(
                                    icon: Icons.laptop,
                                    title: 'Màn hình',
                                    value: product.display,
                                  ),
                                  _SpecificationItem(
                                    icon: Icons.video_settings,
                                    title: 'Card đồ họa',
                                    value: product.graphics,
                                  ),
                                  _SpecificationItem(
                                    icon: Icons.battery_charging_full,
                                    title: 'Pin',
                                    value: product.battery,
                                  ),
                                  _SpecificationItem(
                                    icon: Icons.window,
                                    title: 'Hệ điều hành',
                                    value: product.os,
                                  ),
                                  _SpecificationItem(
                                    icon: Icons.scale,
                                    title: 'Cân nặng',
                                    value: '${product.weight} kg',
                                  ),
                                  _SpecificationItem(
                                    icon: Icons.straighten,
                                    title: 'Kích thước',
                                    value: product.dimensions,
                                  ),
                                  // Tính năng đặc biệt
                                  const SizedBox(height: 16),
                                  const Text(
                                    'Tính năng nổi bật',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ...product.features.map((feature) => Padding(
                                    padding: const EdgeInsets.only(left: 8, bottom: 4),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.check_circle_outline, 
                                          size: 16, 
                                          color: Colors.green
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(feature),
                                        ),
                                      ],
                                    ),
                                  )).toList(),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Sản phẩm tương tự
                  SimilarProducts(
                    currentProduct: product,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              // Nút Thêm vào giỏ hàng
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () async {
                    try {
                      // Thêm vào giỏ hàng
                      cart.addToCart(product);
                      // Cập nhật lên Firebase RTDB
                      await RtdbService.I.addToCartEvent(product);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Đã thêm vào giỏ hàng!'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Thêm không thành công: $e')),
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Thêm vào giỏ'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Nút Mua ngay
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () async {
                    try {
                      // Thêm vào giỏ hàng trước
                      cart.addToCart(product);
                      // Cập nhật lên Firebase RTDB
                      await RtdbService.I.addToCartEvent(product);
                      // Chuyển đến trang thanh toán
                      if (context.mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CheckoutScreen(),
                          ),
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Không thể mua ngay: $e')),
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.shopping_bag),
                  label: const Text('Mua ngay'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
