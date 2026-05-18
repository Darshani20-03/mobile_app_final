import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:io';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();
  
  bool _isLoading = false;
  String? _errorMessage;
  UserModel? _userModel;
  
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserModel? get userModel => _userModel;
  bool get isLoggedIn => _authService.currentUser != null;

  // Sign up method
  Future<bool> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      // 1. Create user in Firebase Auth
      UserCredential? credential = await _authService.signUp(email, password);
      
      // Handle Demo Mode (Firebase not initialized)
      if (credential == null) {
        _userModel = UserModel(
          uid: 'demo_user',
          fullName: fullName,
          email: email,
          createdAt: DateTime.now(),
        );
        notifyListeners();
        return true;
      }

      if (credential.user != null) {
        // 2. Save user data in Firestore
        UserModel newUser = UserModel(
          uid: credential.user!.uid,
          fullName: fullName,
          email: email,
          createdAt: DateTime.now(),
        );
        
        await _firestoreService.saveUser(newUser);
        
        // Note: User registration success, we don't automatically login 
        // as per requirements (navigate to login page only).
        // However, Firebase Auth automatically signs in the user after signUp.
        // We might want to sign out immediately if we want them to login manually.
        await _authService.signOut();
        
        _clearError();
        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      _setError(_getAuthErrorMessage(e.code));
      return false;
    } catch (e) {
      _setError('Signup failed. Please try again.');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Login method
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      UserCredential? credential = await _authService.signIn(email, password);
      
      // Handle Demo Mode (Firebase not initialized)
      if (credential == null) {
        _userModel = UserModel(
          uid: 'demo_user',
          fullName: 'Demo User',
          email: email,
          createdAt: DateTime.now(),
        );
        notifyListeners();
        return true;
      }

      if (credential.user != null) {
        // Fetch user data from Firestore
        _userModel = await _firestoreService.getUser(credential.user!.uid);
        notifyListeners();
        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      _setError(_getAuthErrorMessage(e.code));
      return false;
    } catch (e) {
      _setError('Login failed. Please try again.');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Logout method
  Future<void> logout() async {
    await _authService.signOut();
    _userModel = null;
    notifyListeners();
  }

  // Update user profile in Firestore
  Future<void> updateProfile({required String fullName, required String phoneNumber}) async {
    final user = _authService.currentUser;
    if (user == null || _userModel == null) return;

    try {
      final updatedData = {
        'fullName': fullName,
        'phoneNumber': phoneNumber,
      };

      await FirebaseFirestore.instance.collection('users').doc(user.uid).update(updatedData);
      
      // Update local state
      _userModel = UserModel(
        uid: _userModel!.uid,
        fullName: fullName,
        email: _userModel!.email,
        phoneNumber: phoneNumber,
        profileImage: _userModel!.profileImage,
        createdAt: _userModel!.createdAt,
      );
      
      notifyListeners();
    } catch (e) {
      debugPrint('Error updating profile: $e');
      rethrow;
    }
  }

  // Upload Profile Image
  Future<void> uploadProfileImage() async {
    final user = _authService.currentUser;
    if (user == null || _userModel == null) return;

    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);

    if (pickedFile != null) {
      _setLoading(true);
      try {
        final file = File(pickedFile.path);
        final storageRef = FirebaseStorage.instance.ref().child('user_profiles/${user.uid}.jpg');
        
        await storageRef.putFile(file);
        final downloadUrl = await storageRef.getDownloadURL();

        await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
          'profileImage': downloadUrl,
        });

        _userModel = UserModel(
          uid: _userModel!.uid,
          fullName: _userModel!.fullName,
          email: _userModel!.email,
          phoneNumber: _userModel!.phoneNumber,
          profileImage: downloadUrl,
          createdAt: _userModel!.createdAt,
        );
        notifyListeners();
      } catch (e) {
        debugPrint('Error uploading image: $e');
        rethrow;
      } finally {
        _setLoading(false);
      }
    }
  }

  // Fetch current user data
  Future<void> fetchUserData(String uid) async {
    if (uid == 'demo_user') return;
    _userModel = await _firestoreService.getUser(uid);
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  String _getAuthErrorMessage(String code) {
    switch (code) {
      case 'invalid-email':
        return 'The email address is badly formatted.';
      case 'user-not-found':
        return 'No user found for this email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'email-already-in-use':
        return 'The email address is already in use by another account.';
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'user-disabled':
        return 'This user has been disabled.';
      case 'operation-not-allowed':
        return 'Operation not allowed.';
      default:
        return 'An undefined Authentication Error happened.';
    }
  }
}
