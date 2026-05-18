import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class FirebaseStorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Upload an asset image to Firebase Storage and return the download URL
  Future<String?> uploadAssetImage(String assetPath, String folderName) async {
    try {
      // 1. Load asset as byte data (Works on all platforms)
      final byteData = await rootBundle.load(assetPath);
      final Uint8List uint8list = byteData.buffer.asUint8List(
        byteData.offsetInBytes, 
        byteData.lengthInBytes
      );
      
      // 2. Create storage reference
      String fileName = assetPath.split('/').last;
      Reference ref = _storage.ref().child('$folderName/$fileName');
      
      // 3. Upload data (Using putData instead of putFile for Web compatibility)
      // We set the contentType so images display correctly in browser
      SettableMetadata metadata = SettableMetadata(contentType: 'image/jpeg');
      
      UploadTask uploadTask = ref.putData(uint8list, metadata);
      TaskSnapshot snapshot = await uploadTask;
      
      // 4. Get and return download URL
      String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      debugPrint('Error uploading asset to storage: $e');
      rethrow;
    }
  }
}
