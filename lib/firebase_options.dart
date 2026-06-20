import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.windows:
        return windows;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // Ganti nilai 'DUMMY_...' dengan data dari Firebase Console jika Anda ingin menghubungkan database asli nanti.
  // Untuk saat ini, gunakan data ini agar aplikasi Anda bisa di-compile dan dijalankan terlebih dahulu.

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'https://api.spaceflightnewsapi.net/v4/articles/?limit=20',
    appId: '1:1462300123:android:dummyappid123456',
    messagingSenderId: '1462300123',
    projectId: 'spacenews-danu-1462300123',
    storageBucket: 'spacenews-danu-1462300123.appspot.com',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'https://api.spaceflightnewsapi.net/v4/articles/?limit=20',
    appId: '1:1462300123:web:dummyappid1234567890',
    messagingSenderId: '1462300123',
    projectId: 'spacenews-danu-1462300123',
    authDomain: 'spacenews-danu-1462300123.firebaseapp.com',
    storageBucket: 'spacenews-danu-1462300123.appspot.com',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'https://api.spaceflightnewsapi.net/v4/articles/?limit=20',
    appId: '1:1462300123:windows:dummyappid123456',
    messagingSenderId: '1462300123',
    projectId: 'spacenews-danu-1462300123',
    authDomain: 'spacenews-danu-1462300123.firebaseapp.com',
    storageBucket: 'spacenews-danu-1462300123.appspot.com',
  );
}