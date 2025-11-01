// lib/models/product.dart
// Không cần import Material nếu bạn không dùng Color, IconData, ...
// => bạn có thể xóa import để tránh cảnh báo "unused import".

// import 'package:flutter/material.dart'; // <- xóa nếu không dùng

enum Category { gaming, office, design, study, premium }

String categoryLabel(Category c) {
  switch (c) {
    case Category.gaming:
      return "Gaming";
    case Category.office:
      return "Văn phòng";
    case Category.design:
      return "Đồ họa";
    case Category.study:
      return "Học tập";
    case Category.premium:
      return "Cao cấp";
  }
}

class Product {
  final String name;
  final double price;
  final String image;
  final Category category;
  
  // Thông số kỹ thuật
  final String processor; // CPU
  final String ram; // RAM
  final String storage; // Ổ cứng
  final String display; // Màn hình
  final String graphics; // Card đồ họa
  final String battery; // Pin
  final String os; // Hệ điều hành
  final double weight; // Cân nặng (kg)
  final String dimensions; // Kích thước
  final List<String> features; // Tính năng đặc biệt

  const Product({
    required this.name,
    required this.price,
    required this.image,
    required this.category,
    this.processor = 'Chưa cập nhật',
    this.ram = 'Chưa cập nhật',
    this.storage = 'Chưa cập nhật',
    this.display = 'Chưa cập nhật',
    this.graphics = 'Chưa cập nhật',
    this.battery = 'Chưa cập nhật',
    this.os = 'Chưa cập nhật',
    this.weight = 0.0,
    this.dimensions = 'Chưa cập nhật',
    this.features = const ['Đang cập nhật thông tin'],
  });
}
