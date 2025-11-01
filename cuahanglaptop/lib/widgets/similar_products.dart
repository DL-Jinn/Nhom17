import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/products_seed.dart';
import 'product_card.dart';

class SimilarProducts extends StatelessWidget {
  final Product currentProduct;

  const SimilarProducts({
    super.key,
    required this.currentProduct,
  });

  List<Product> _getSimilarProducts() {
    // Lọc ra các sản phẩm cùng danh mục, ngoại trừ sản phẩm hiện tại
    final similarProducts = kSeedProducts
        .where((product) =>
            product.category == currentProduct.category &&
            product.name != currentProduct.name)
        .toList();

    // Sắp xếp theo giá gần với sản phẩm hiện tại nhất
    similarProducts.sort((a, b) {
      final priceDiffA = (a.price - currentProduct.price).abs();
      final priceDiffB = (b.price - currentProduct.price).abs();
      return priceDiffA.compareTo(priceDiffB);
    });

    // Trả về tối đa 5 sản phẩm tương tự
    return similarProducts.take(5).toList();
  }

  @override
  Widget build(BuildContext context) {
    final similarProducts = _getSimilarProducts();

    if (similarProducts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            'Sản phẩm tương tự',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            itemCount: similarProducts.length,
            itemBuilder: (context, index) {
              return SizedBox(
                width: 200,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: ProductCard(
                    product: similarProducts[index],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}