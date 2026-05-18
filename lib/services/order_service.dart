import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/order_model.dart';

class OrderService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user's order collection reference
  CollectionReference<Map<String, dynamic>>? get _orderRef {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _db.collection('users').doc(uid).collection('orders');
  }

  // Save new order to Firestore
  Future<void> saveOrder(OrderModel order) async {
    final ref = _orderRef;
    if (ref == null) throw Exception("User not logged in");

    try {
      await ref.doc(order.orderId).set(order.toMap());
    } catch (e) {
      rethrow;
    }
  }

  // Get user's orders stream
  Stream<List<OrderModel>> getOrdersStream() {
    final ref = _orderRef;
    if (ref == null) return Stream.value([]);

    return ref
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => OrderModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Generate unique order ID
  String generateOrderId() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final random = (timestamp % 10000).toString().padLeft(4, '0');
    return 'ORD$random';
  }
}
