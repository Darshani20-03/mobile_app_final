import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for ios - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCgheRGQI6qK-oEKxpAtm6-VCYS5W4AEjc',
    appId: '1:206068045329:web:029437f3e78180436f03b0',
    messagingSenderId: '206068045329',
    projectId: 'fashion-mart-23da2-0965',
    authDomain: 'fashion-mart-23da2-0965.firebaseapp.com',
    storageBucket: 'fashion-mart-23da2-0965.appspot.com',
    measurementId: 'G-2J9SH08ZHS',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDzOrmoGHpsiIwjKs-DQNi3WWVBsyGwBrQ',
    appId: '1:206068045329:android:1e8da7ad3ecdf11c6f03b0',
    messagingSenderId: '206068045329',
    projectId: 'fashion-mart-23da2-0965',
    storageBucket: 'fashion-mart-23da2-0965.appspot.com',
  );
}