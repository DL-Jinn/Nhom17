// lib/data/products_seed.dart
import '../models/product.dart';

/// Danh sách sản phẩm mẫu (dùng để hiển thị trên Home + Category)
const List<Product> kSeedProducts = [
  // PREMIUM
  Product(
    name: "MacBook Pro 14 M2 Pro",
    price: 3200,
    image: "assets/laptop2.jpg",
    category: Category.premium,
    processor: "Apple M2 Pro 12-core CPU",
    ram: "16GB Unified Memory",
    storage: "512GB SSD",
    display: "14.2-inch Liquid Retina XDR (3024x1964)",
    graphics: "19-core GPU",
    battery: "70Wh lithium-polymer",
    os: "macOS Ventura",
    weight: 1.6,
    dimensions: "31.26 x 22.12 x 1.55 cm",
    features: [
      "ProMotion technology",
      "True Tone display",
      "Thunderbolt 4 ports",
      "MagSafe 3 charging",
      "1080p FaceTime HD camera"
    ],
  ),
  Product(
    name: "Dell XPS 13 Plus",
    price: 2500,
    image: "assets/laptop1.jpg",
    category: Category.premium,
  ),
  Product(
    name: "HP Spectre x360 14",
    price: 2800,
    image: "assets/laptop3.jpg",
    category: Category.premium,
  ),
  Product(
    name: "ASUS ZenBook S 13 OLED",
    price: 2300,
    image: "assets/laptop4.jpg",
    category: Category.premium,
  ),

  // GAMING
  Product(
    name: "ASUS ROG Strix G15",
    price: 3100,
    image: "assets/laptop4.jpg",
    category: Category.gaming,
  ),
  Product(
    name: "MSI Katana 15",
    price: 2100,
    image: "assets/laptop1.jpg",
    category: Category.gaming,
  ),
  Product(
    name: "Acer Predator Helios 300",
    price: 2400,
    image: "assets/laptop2.jpg",
    category: Category.gaming,
  ),
  Product(
    name: "Lenovo Legion 5",
    price: 2200,
    image: "assets/laptop3.jpg",
    category: Category.gaming,
  ),

  // OFFICE (Văn phòng)
  Product(
    name: "Dell Inspiron 14",
    price: 950,
    image: "assets/laptop1.jpg",
    category: Category.office,
  ),
  Product(
    name: "HP Pavilion 15",
    price: 1050,
    image: "assets/laptop3.jpg",
    category: Category.office,
  ),
  Product(
    name: "ASUS Vivobook 15",
    price: 980,
    image: "assets/laptop2.jpg",
    category: Category.office,
  ),
  Product(
    name: "Lenovo ThinkBook 14",
    price: 1100,
    image: "assets/laptop4.jpg",
    category: Category.office,
  ),

  // DESIGN (Đồ họa)
  Product(
    name: "MacBook Air 15 M2",
    price: 1900,
    image: "assets/laptop2.jpg",
    category: Category.design,
  ),
  Product(
    name: "Dell XPS 15 Creator",
    price: 2600,
    image: "assets/laptop1.jpg",
    category: Category.design,
  ),
  Product(
    name: "MSI Creator Z16",
    price: 2850,
    image: "assets/laptop3.jpg",
    category: Category.design,
  ),
  Product(
    name: "ASUS ProArt Studiobook",
    price: 3000,
    image: "assets/laptop4.jpg",
    category: Category.design,
  ),

  // STUDY (Học tập)
  Product(
    name: "Acer Aspire 5",
    price: 700,
    image: "assets/laptop1.jpg",
    category: Category.study,
  ),
  Product(
    name: "Lenovo IdeaPad 3",
    price: 620,
    image: "assets/laptop3.jpg",
    category: Category.study,
  ),
  Product(
    name: "HP 14s",
    price: 640,
    image: "assets/laptop2.jpg",
    category: Category.study,
  ),
  Product(
    name: "ASUS Chromebook Flip",
    price: 520,
    image: "assets/laptop4.jpg",
    category: Category.study,
  ),
];
