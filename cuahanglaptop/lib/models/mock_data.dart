import 'product.dart';

class MockData {
  static List<Product> products = [
    Product(
      name: 'Dell XPS 15',
      price: 1999.99,
      image: 'assets/images/dell_xps_15.jpg',
      category: Category.premium,
      processor: 'Intel Core i7-11800H',
      ram: '16GB DDR4',
      storage: '1TB SSD',
      display: '15.6" 4K OLED',
      graphics: 'NVIDIA RTX 3050 Ti',
      battery: '86Whr',
      os: 'Windows 11 Pro',
      weight: 1.8,
      dimensions: '354 x 235 x 18 mm',
      features: ['4K OLED Display', 'Premium Design', 'Thunderbolt 4'],
    ),
    Product(
      name: 'Lenovo Legion 5',
      price: 1299.99,
      image: 'assets/images/lenovo_legion_5.jpg',
      category: Category.gaming,
      processor: 'AMD Ryzen 7 5800H',
      ram: '16GB DDR4',
      storage: '512GB SSD',
      display: '15.6" 165Hz FHD',
      graphics: 'NVIDIA RTX 3060',
      battery: '80Whr',
      os: 'Windows 11 Home',
      weight: 2.4,
      dimensions: '363 x 260 x 23.5 mm',
      features: ['165Hz Display', 'RGB Keyboard', 'Military-Grade Durability'],
    ),
    Product(
      name: 'MacBook Air M1',
      price: 999.99,
      image: 'assets/images/macbook_air.jpg',
      category: Category.premium,
      processor: 'Apple M1',
      ram: '8GB Unified Memory',
      storage: '256GB SSD',
      display: '13.3" Retina',
      graphics: 'Apple 7-core GPU',
      battery: '49.9Whr',
      os: 'macOS',
      weight: 1.29,
      dimensions: '304.1 x 212.4 x 16.1 mm',
      features: ['Retina Display', 'Silent Operation', 'Touch ID'],
    ),
    Product(
      name: 'Acer Swift 3',
      price: 699.99,
      image: 'assets/images/acer_swift_3.jpg',
      category: Category.study,
      processor: 'AMD Ryzen 5 5500U',
      ram: '8GB DDR4',
      storage: '512GB SSD',
      display: '14" FHD IPS',
      graphics: 'AMD Radeon Graphics',
      battery: '48Whr',
      os: 'Windows 11 Home',
      weight: 1.2,
      dimensions: '323.4 x 218.9 x 15.9 mm',
      features: ['Lightweight', 'Long Battery Life', 'Fingerprint Reader'],
    ),
  ];

  static List<Product> getProductsByCategory(Category category) {
    return products.where((product) => product.category == category).toList();
  }

  static List<Product> getSimilarProducts(Product product, {int limit = 5}) {
    return products
        .where((p) => p.category == product.category && p.name != product.name)
        .take(limit)
        .toList();
  }
}