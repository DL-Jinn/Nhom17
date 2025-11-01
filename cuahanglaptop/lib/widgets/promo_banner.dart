import 'package:flutter/material.dart';
import 'simple_carousel.dart';

class PromoBanner extends StatefulWidget {
  const PromoBanner({super.key});

  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  // state now driven by SimpleCarousel
  final List<PromoItem> _promoItems = [
    PromoItem(
      image: "assets/laptop1.jpg",
      title: "Khuyến mãi đầu năm",
      subtitle: "Giảm đến 20% cho laptop gaming",
    ),
    PromoItem(
      image: "assets/laptop2.jpg", 
      title: "Ưu đãi sinh viên",
      subtitle: "Giảm thêm 5% khi mua laptop học tập",
    ),
    PromoItem(
      image: "assets/laptop3.jpg",
      title: "Sale cuối tuần",
      subtitle: "Tặng phụ kiện cao cấp",
    ),
    PromoItem(
      image: "assets/laptop4.jpg",
      title: "Black Friday",
      subtitle: "Giảm sốc đến 30% toàn bộ sản phẩm",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
            SimpleCarousel(
              itemCount: _promoItems.length,
              height: 200,
              itemBuilder: (context, index) {
                final item = _promoItems[index];
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 0.0),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Stack(
                      children: [
                        // Hình ảnh khuyến mãi
                        Image.asset(
                          item.image,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                        // Overlay gradient để text dễ đọc
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.7),
                              ],
                            ),
                          ),
                        ),
                        // Text thông tin khuyến mãi
                        Positioned(
                          bottom: 20,
                          left: 20,
                          right: 20,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                item.subtitle,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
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
        const SizedBox(height: 10),
      ],
    );
  }
}

class PromoItem {
  final String image;
  final String title;
  final String subtitle;

  PromoItem({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}