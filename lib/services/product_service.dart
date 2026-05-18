import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';
import 'package:flutter/foundation.dart';

class ProductService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String _collection = 'products';

  // Get all products as a stream
  Stream<List<ProductModel>> getAllProducts() {
    return _db.collection(_collection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Get products by category as a stream
  Stream<List<ProductModel>> getProductsByCategory(String category) {
    return _db.collection(_collection)
        .where('category', isEqualTo: category)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Get popular products as a stream
  Stream<List<ProductModel>> getPopularProducts() {
    return _db.collection(_collection)
        .where('isPopular', isEqualTo: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Search products by name (Future-based for one-time queries)
  Future<List<ProductModel>> searchProducts(String query) async {
    if (query.isEmpty) {
      final snapshot = await _db.collection(_collection).get();
      return snapshot.docs.map((doc) => ProductModel.fromMap(doc.data(), doc.id)).toList();
    }
    final snapshot = await _db.collection(_collection)
        .where('name', isGreaterThanOrEqualTo: query)
        .where('name', isLessThanOrEqualTo: '$query\uf8ff')
        .get();
    return snapshot.docs
        .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  // Get products by category (Future-based for one-time queries)
  Future<List<ProductModel>> getProductsByCategoryFuture(String category) async {
    final snapshot = await _db.collection(_collection)
        .where('category', isEqualTo: category)
        .get();
    return snapshot.docs
        .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  // Seeding helper to create documents in Firestore using local asset paths
  Future<void> seedProducts(List<Map<String, dynamic>> productData) async {
    int successCount = 0;
    for (var data in productData) {
      try {
        // Use the local asset path directly in Firestore as requested
        // Our UI already handles both NetworkImage and AssetImage
        String imageUrl = data['assetPath'];

        // 1. Create ProductModel
        final product = ProductModel(
          productId: _db.collection(_collection).doc().id,
          name: data['name'],
          description: data['description'],
          price: data['price'],
          category: data['category'],
          imageUrl: imageUrl, // Stores 'assets/ladeis/...' etc.
          createdAt: DateTime.now(),
          isPopular: data['isPopular'] ?? false,
          stockQuantity: data['stockQuantity'] ?? 10,
          brand: data['brand'],
          sizes: data['sizes'],
          colors: data['colors'],
        );
        
        // 2. Save to Firestore
        await _db.collection(_collection).doc(product.productId).set(product.toMap());
        successCount++;
        debugPrint('Successfully seeded to Firestore: ${product.name}');
      } catch (e) {
        debugPrint('Error seeding to Firestore ${data['name']}: $e');
        rethrow;
      }
    }
    debugPrint('Seeding to Firestore completed. Total: $successCount');
  }
}
