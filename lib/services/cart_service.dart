import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/cart_model.dart';
import '../models/product_model.dart';

class CartService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get the current user's cart subcollection reference
  CollectionReference<Map<String, dynamic>>? get _cartRef {
    final user = _auth.currentUser;
    if (user == null) {
      debugPrint('CartService: No user logged in');
      return null;
    }
    return _db.collection('users').doc(user.uid).collection('cart');
  }

  // Real-time stream of cart items
  Stream<List<CartModel>> getCartStream() {
    final ref = _cartRef;
    if (ref == null) return Stream.value([]);
    return ref
        .orderBy('addedAt', descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => CartModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Get cart items (one-time fetch)
  Future<List<CartModel>> getCartItems() async {
    final ref = _cartRef;
    if (ref == null) return [];
    final snapshot = await ref.orderBy('addedAt').get();
    return snapshot.docs
        .map((doc) => CartModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  // Add product to cart using a deterministic ID
  Future<void> addToCart(ProductModel product, {String? selectedSize, String? selectedColor, int quantity = 1}) async {
    final ref = _cartRef;
    if (ref == null) throw Exception('User not logged in');

    try {
      final String variationId = '${product.productId}_${selectedSize ?? 'default'}_${selectedColor ?? 'default'}';
      final docRef = ref.doc(variationId);

      debugPrint('CartService: Attempting to add ${product.name} to Firestore...');
      
      final doc = await docRef.get();

      if (doc.exists) {
        final currentQty = (doc.data()?['quantity'] as num?)?.toInt() ?? 0;
        final newQty = currentQty + quantity;
        await docRef.update({
          'quantity': newQty,
          'totalPrice': product.price * newQty,
          'addedAt': FieldValue.serverTimestamp(),
        });
        debugPrint('CartService: SUCCESS - Updated quantity for ${product.name} in Firestore');
      } else {
        final cartItem = CartModel(
          cartItemId: variationId,
          productId: product.productId,
          productName: product.name,
          productPrice: product.price,
          productImage: product.imageUrl,
          quantity: quantity,
          category: product.category,
          selectedSize: selectedSize,
          selectedColor: selectedColor,
          addedAt: DateTime.now(),
        );
        await docRef.set(cartItem.toMap());
        debugPrint('CartService: SUCCESS - Created new entry for ${product.name} in Firestore');
      }
    } catch (e) {
      debugPrint('CartService FIREBASE ERROR: $e');
      rethrow;
    }
  }

  // Remove a cart item
  Future<void> removeFromCart(String cartItemId) async {
    final ref = _cartRef;
    if (ref == null) return;
    try {
      await ref.doc(cartItemId).delete();
      debugPrint('CartService: Deleted item $cartItemId');
    } catch (e) {
      debugPrint('CartService ERROR deleting: $e');
    }
  }

  // Update quantity
  Future<void> updateQuantity(String cartItemId, double productPrice, int newQuantity) async {
    final ref = _cartRef;
    if (ref == null) return;
    if (newQuantity < 1) {
      await removeFromCart(cartItemId);
      return;
    }
    await ref.doc(cartItemId).update({
      'quantity': newQuantity,
      'totalPrice': productPrice * newQuantity,
    });
  }

  // Clear entire cart
  Future<void> clearCart() async {
    final ref = _cartRef;
    if (ref == null) return;
    final snapshot = await ref.get();
    final batch = _db.batch();
    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
    debugPrint('CartService: Cart cleared in Firestore');
  }

  // Total count stream
  Stream<int> getCartCountStream() {
    final ref = _cartRef;
    if (ref == null) return Stream.value(0);
    return ref.snapshots().map((snap) {
      int count = 0;
      for (final doc in snap.docs) {
        count += (doc.data()['quantity'] as num?)?.toInt() ?? 1;
      }
      return count;
    });
  }
}
