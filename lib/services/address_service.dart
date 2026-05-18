import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/address_model.dart';

class AddressService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user's address collection reference
  CollectionReference<Map<String, dynamic>>? get _addressRef {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _db.collection('users').doc(uid).collection('addresses');
  }

  // Delete an address
  Future<void> deleteAddress(String addressId) async {
    final ref = _addressRef;
    if (ref == null) return;
    await ref.doc(addressId).delete();
  }

  // Set an address as default
  Future<void> setDefaultAddress(String addressId) async {
    final ref = _addressRef;
    if (ref == null) return;

    final batch = _db.batch();
    
    // Unset current default
    final query = await ref.where('isDefault', isEqualTo: true).get();
    for (var doc in query.docs) {
      batch.update(doc.reference, {'isDefault': false});
    }

    // Set new default
    batch.update(ref.doc(addressId), {'isDefault': true});
    
    await batch.commit();
  }

  // Save new address
  Future<void> saveAddress(AddressModel address) async {
    final ref = _addressRef;
    if (ref == null) throw Exception("User not logged in");

    try {
      // If this is set as default, unset others first
      if (address.isDefault) {
        final query = await ref.where('isDefault', isEqualTo: true).get();
        for (var doc in query.docs) {
          await doc.reference.update({'isDefault': false});
        }
      }

      await ref.add(address.toMap());
    } catch (e) {
      rethrow;
    }
  }

  // Get saved addresses stream
  Stream<List<AddressModel>> getAddressesStream() {
    final ref = _addressRef;
    if (ref == null) return Stream.value([]);

    return ref
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => AddressModel.fromMap(doc.data(), doc.id))
            .toList());
  }
}
