// Firebase settings for each platform (Firebase project "dress-d5b25").
// Android values come from android/app/google-services.json.
// Web and iOS are not registered yet: running
// `dart pub global run flutterfire_cli:flutterfire configure`
// regenerates this whole file with every platform filled in.
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'Firebase is not configured for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBYpdAaLcPjJ3qSvVydqb-_C2a3ozajyM0',
    appId: '1:78135183231:android:b8eee659629b2619dabc4a',
    messagingSenderId: '78135183231',
    projectId: 'dress-d5b25',
    storageBucket: 'dress-d5b25.firebasestorage.app',
  );
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDMlBMbmsiuCSFdZhp73_iAOkMhgSgn6GU',
    appId: '1:78135183231:web:a8de46f387e49d51dabc4a',
    messagingSenderId: '78135183231',
    projectId: 'dress-d5b25',
    authDomain: 'dress-d5b25.firebaseapp.com',
    storageBucket: 'dress-d5b25.firebasestorage.app',
    measurementId: 'G-XB4HF3CHKD',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCl8VUuEyKPex-RIfm40oakQfJK3ViQLOg',
    appId: '1:78135183231:ios:b38a1a8c1d6841e6dabc4a',
    messagingSenderId: '78135183231',
    projectId: 'dress-d5b25',
    storageBucket: 'dress-d5b25.firebasestorage.app',
    iosBundleId: 'com.example.flutterproject',
  );
}
