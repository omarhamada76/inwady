import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF0F4C81);
  static const Color secondary = Color(0xFF6FCF97);
  static const Color accent = Color(0xFF4DA6FF);
  static const Color background = Color(0xFFF4F8FC);
  
  // Clinical & Pharmacy Special Accents
  static const Color clinicalEmerald = Color(0xFF0D9488); // Deep medical teal/emerald
  static const Color clinicalMint = Color(0xFFCCFBF1);    // Soft mint background
  static const Color coolingBlue = Color(0xFF38BDF8);     // Icy active blue for cold chain
  static const Color coolingIce = Color(0xFFE0F2FE);      // Light blue cold chain container background
  static const Color coolingText = Color(0xFF0369A1);     // Cold blue text
  
  static const Color glassSurface = Color(0xB2FFFFFF); // 0.7 opacity
  static const Color glassBorder = Color(0x4DFFFFFF);  // 0.3 opacity
  
  static const Color textPrimary = Color(0xFF1D2939);
  static const Color textSecondary = Color(0xFF667085);
  
  static const Color error = Color(0xFFF04438);
  static const Color success = Color(0xFF12B76A);
  static const Color warning = Color(0xFFF79009);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primary,
      Color(0xFF1A5F9E),
    ],
  );

  static const LinearGradient wellnessGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      secondary,
      Color(0xFF86E2A5),
    ],
  );
}
