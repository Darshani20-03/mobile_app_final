import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models/user_model.dart';

class FirestoreService {
  FirebaseFirestore? get _db {
    try {
      if (Firebase.apps.isNotEmpty) {
        return FirebaseFirestore.instance;
      }
    } catch (e) {
      debugPrint("Firebase connection check error: $e");
    }
    return null;
  }
  
  final String _collection = 'users';

  // Save user data to Firestore
  Future<void> saveUser(UserModel user) async {
    if (_db == null) return;
    try {
      await _db!.collection(_collection).doc(user.uid).set(user.toMap());
    } catch (e) {
      rethrow;
    }
  }

  // Fetch user data from Firestore
  Future<UserModel?> getUser(String uid) async {
    if (_db == null) return null;
    try {
      DocumentSnapshot doc = await _db!.collection(_collection).doc(uid).get();
      if (doc.exists) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // Stream user data for real-time updates
  Stream<UserModel?> userStream(String uid) {
    if (_db == null) return Stream.value(null);
    return _db!.collection(_collection).doc(uid).snapshots().map((doc) {
      if (doc.exists) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    });
  }
}
