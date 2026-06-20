// lib/widgets/spacenews_logo.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';

class SpaceNewsLogo extends StatelessWidget {
  final double size;
  const SpaceNewsLogo({super.key, this.size = 1.0});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Mengganti emoji roket dengan aset gambar dari assets/toko.jpg
        Container(
          width: 64 * size,
          height: 64 * size,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGrad,
            borderRadius: BorderRadius.circular(16 * size),
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
            image: const DecorationImage(
              image: AssetImage('assets/toko.jpg'),
              fit: BoxFit.cover, // Gambar memenuhi seluruh area kotak container
            ),
          ),
        ),
        SizedBox(height: 12 * size),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Space',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 26 * size,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              TextSpan(
                text: 'News',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 26 * size,
                  fontWeight: FontWeight.w700,
                  color: AppColors.accent,
                ),
              ),
              TextSpan(
                text: ' Core',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 14 * size,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecond,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}