import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String productId;
  final String name;
  final String description;
  final double price;
  final String category;
  final String imageUrl;
  final DateTime createdAt;
  final bool isPopular;
  final int stockQuantity;
  final String? brand;
  final List<String>? sizes;
  final List<String>? colors;

  ProductModel({
    required this.productId,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
    required this.createdAt,
    this.isPopular = false,
    this.stockQuantity = 0,
    this.brand,
    this.sizes,
    this.colors,
  });

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'imageUrl': imageUrl,
      'createdAt': Timestamp.fromDate(createdAt),
      'isPopular': isPopular,
      'stockQuantity': stockQuantity,
      'brand': brand,
      'sizes': sizes,
      'colors': colors,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map, String docId) {
    return ProductModel(
      productId: docId,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      category: map['category'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isPopular: map['isPopular'] ?? false,
      stockQuantity: map['stockQuantity'] ?? 0,
      brand: map['brand'],
      sizes: map['sizes'] != null ? List<String>.from(map['sizes']) : null,
      colors: map['colors'] != null ? List<String>.from(map['colors']) : null,
    );
  }
}
