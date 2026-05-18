import 'package:cloud_firestore/cloud_firestore.dart';

class CartModel {
  final String cartItemId;
  final String productId;
  final String productName;
  final double productPrice;
  final String productImage;
  final int quantity;
  final String category;
  final String? selectedSize;
  final String? selectedColor;
  final DateTime addedAt;

  CartModel({
    required this.cartItemId,
    required this.productId,
    required this.productName,
    required this.productPrice,
    required this.productImage,
    required this.quantity,
    required this.category,
    this.selectedSize,
    this.selectedColor,
    required this.addedAt,
  });

  double get totalPrice => productPrice * quantity;

  factory CartModel.fromMap(Map<String, dynamic> map, String docId) {
    return CartModel(
      cartItemId: docId,
      productId: map['productId'] as String? ?? '',
      productName: map['productName'] as String? ?? '',
      productPrice: (map['productPrice'] as num?)?.toDouble() ?? 0.0,
      productImage: map['productImage'] as String? ?? '',
      quantity: (map['quantity'] as num?)?.toInt() ?? 1,
      category: map['category'] as String? ?? '',
      selectedSize: map['selectedSize'] as String?,
      selectedColor: map['selectedColor'] as String?,
      addedAt: (map['addedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'productPrice': productPrice,
      'productImage': productImage,
      'quantity': quantity,
      'totalPrice': totalPrice,
      'category': category,
      'selectedSize': selectedSize,
      'selectedColor': selectedColor,
      'addedAt': Timestamp.fromDate(addedAt),
    };
  }

  CartModel copyWith({int? quantity}) {
    return CartModel(
      cartItemId: cartItemId,
      productId: productId,
      productName: productName,
      productPrice: productPrice,
      productImage: productImage,
      quantity: quantity ?? this.quantity,
      category: category,
      selectedSize: selectedSize,
      selectedColor: selectedColor,
      addedAt: addedAt,
    );
  }
}
