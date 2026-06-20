// lib/main.dart

import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart'; // Beri komentar jika tidak dipakai
import 'utils/app_theme.dart';
import 'screens/splash_screen.dart';
// import 'firebase_options.dart'; // Beri komentar

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Beri komentar pada block Firebase ini agar browser tidak error
  /*
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  */

  runApp(const SpaceNewsApp());
}

class SpaceNewsApp extends StatelessWidget {
  const SpaceNewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const SplashScreen(),
    );
  }
}