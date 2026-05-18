import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/payment_model.dart';

class PaymentService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user's payment collection reference
  CollectionReference<Map<String, dynamic>>? get _paymentRef {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _db.collection('users').doc(uid).collection('paymentMethods');
  }

  // Save new payment method
  Future<void> savePaymentMethod(PaymentModel payment) async {
    final ref = _paymentRef;
    if (ref == null) throw Exception("User not logged in");

    try {
      await ref.add(payment.toMap());
    } catch (e) {
      rethrow;
    }
  }

  // Get payment methods stream
  Stream<List<PaymentModel>> getPaymentMethodsStream() {
    final ref = _paymentRef;
    if (ref == null) return Stream.value([]);

    return ref
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => PaymentModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Delete payment method
  Future<void> deletePaymentMethod(String paymentId) async {
    final ref = _paymentRef;
    if (ref == null) return;
    await ref.doc(paymentId).delete();
  }
}
