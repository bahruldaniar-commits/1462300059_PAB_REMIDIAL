import 'dart:async';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../utils/app_theme.dart';
import '../widgets/spacenews_logo.dart';
import 'home_screen.dart';             // Diubah: Hapus '../' karena sejajar di folder screens
import 'auth/register_screen.dart';    // Diubah: Hapus '../' karena folder auth ada di dalam screens

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    // Animasi fade-in logo
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut),
    );
    _animCtrl.forward();

    // Delay 3 detik lalu cek session
    Timer(const Duration(seconds: 3), _checkSession);
  }

  Future<void> _checkSession() async {
    if (!mounted) return;

    // BYPASS: Langsung arahkan ke RegisterScreen (Halaman Daftar) sesuai spesifikasi soal
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const RegisterScreen()),
    );
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Perbaikan: Mengambil skema warna langsung dari tema aktif (Theme.of(context))
    // untuk menghindari error pencarian kelas AppColors yang tidak terdefinisi.
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Background stars decoration
          Positioned.fill(
            child: CustomPaint(painter: _StarsPainter()),
          ),
          // Centered content
          Center(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SpaceNewsLogo(size: 1.2),
                  const SizedBox(height: 60),
                  // Progress indicator
                  SizedBox(
                    width: 32,
                    height: 32,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        theme.colorScheme.secondary.withOpacity(0.8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Loading the universe...',
                    style: TextStyle(
                      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.6) ?? Colors.grey,
                      fontSize: 13,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Version di bawah
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Text(
              'v1.0.0',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: theme.textTheme.bodyMedium?.color?.withOpacity(0.3) ?? Colors.grey.withOpacity(0.3),
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Simple stars background painter
class _StarsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.3);
    final stars = [
      const Offset(0.1, 0.1), const Offset(0.8, 0.05), const Offset(0.5, 0.2),
      const Offset(0.2, 0.4), const Offset(0.9, 0.3), const Offset(0.3, 0.7),
      const Offset(0.7, 0.6), const Offset(0.15, 0.85), const Offset(0.6, 0.9),
      const Offset(0.45, 0.5), const Offset(0.85, 0.75), const Offset(0.05, 0.55),
    ];
    for (final s in stars) {
      canvas.drawCircle(
        Offset(s.dx * size.width, s.dy * size.height),
        1.5,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_) => false;
}