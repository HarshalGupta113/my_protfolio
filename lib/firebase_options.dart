// File generated/templated for Firebase initialization.
// Replace with real values by running:
//   flutterfire configure
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static const String _placeholder = 'YOUR_FIREBASE_API_KEY';

  /// Returns true once real Firebase credentials have been configured
  /// (either manually below or by running `flutterfire configure`).
  static bool get isConfigured {
    final options = currentPlatform;
    return options.apiKey.isNotEmpty &&
        options.apiKey != _placeholder &&
        !options.projectId.startsWith('YOUR_');
  }

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDFvaiRq2fJwDYCyKjDYhU4tcflLCbX4aE',
    appId: '1:419720321898:web:dc4007adcab6914371a313',
    messagingSenderId: '419720321898',
    projectId: 'my-portfolio-2065c',
    authDomain: 'my-portfolio-2065c.firebaseapp.com',
    storageBucket: 'my-portfolio-2065c.firebasestorage.app',
    measurementId: 'G-Q7M3KD2L8C',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDM_bkuJsKNFAMOXMn5Rx-tClsksDgicBI',
    appId: '1:419720321898:android:fa42eb81bfc4483871a313',
    messagingSenderId: '419720321898',
    projectId: 'my-portfolio-2065c',
    storageBucket: 'my-portfolio-2065c.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDecXvUwOtigtiuIdmct54tgQCKSLIoDmg',
    appId: '1:419720321898:ios:470570ddf9b4ba3871a313',
    messagingSenderId: '419720321898',
    projectId: 'my-portfolio-2065c',
    storageBucket: 'my-portfolio-2065c.firebasestorage.app',
    iosBundleId: 'com.example.myProtfolio',
  );

  static const FirebaseOptions macos = ios;

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDFvaiRq2fJwDYCyKjDYhU4tcflLCbX4aE',
    appId: '1:419720321898:web:451c575069ef696971a313',
    messagingSenderId: '419720321898',
    projectId: 'my-portfolio-2065c',
    authDomain: 'my-portfolio-2065c.firebaseapp.com',
    storageBucket: 'my-portfolio-2065c.firebasestorage.app',
    measurementId: 'G-6YLN3N1KXE',
  );
}
