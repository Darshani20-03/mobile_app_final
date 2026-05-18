import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String orderId;
  final List<OrderItemModel> products;
  final double totalPrice;
  final int totalItems;
  final String deliveryAddress;
  final String paymentMethod;
  final String orderStatus;
  final DateTime? createdAt;

  OrderModel({
    required this.orderId,
    required this.products,
    required this.totalPrice,
    required this.totalItems,
    required this.deliveryAddress,
    required this.paymentMethod,
    this.orderStatus = 'Pending',
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'products': products.map((x) => x.toMap()).toList(),
      'totalPrice': totalPrice,
      'totalItems': totalItems,
      'deliveryAddress': deliveryAddress,
      'paymentMethod': paymentMethod,
      'orderStatus': orderStatus,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map, String docId) {
    return OrderModel(
      orderId: docId,
      products: List<OrderItemModel>.from(
          (map['products'] as List).map((x) => OrderItemModel.fromMap(x))),
      totalPrice: (map['totalPrice'] as num).toDouble(),
      totalItems: map['totalItems'] as int,
      deliveryAddress: map['deliveryAddress'] ?? '',
      paymentMethod: map['paymentMethod'] ?? '',
      orderStatus: map['orderStatus'] ?? 'Pending',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}

class OrderItemModel {
  final String productId;
  final String productName;
  final double productPrice;
  final String productImage;
  final int quantity;

  OrderItemModel({
    required this.productId,
    required this.productName,
    required this.productPrice,
    required this.productImage,
    required this.quantity,
  });

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'productPrice': productPrice,
      'productImage': productImage,
      'quantity': quantity,
    };
  }

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      productId: map['productId'] ?? '',
      productName: map['productName'] ?? '',
      productPrice: (map['productPrice'] as num).toDouble(),
      productImage: map['productImage'] ?? '',
      quantity: map['quantity'] as int,
    );
  }
}
