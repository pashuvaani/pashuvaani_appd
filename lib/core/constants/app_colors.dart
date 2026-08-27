import 'package:flutter/material.dart';

class AppColors {
  // Official Color Palette
  static const Color primaryDeepGreen = Color(0xFF08765B); // 🌲 Primary Deep Green
  static const Color primaryGreen = Color(0xFF0E8F6D);     // 🟢 Primary Green
  static const Color teal = Color(0xFF16A6A0);             // 🟦🟢 Teal
  static const Color brightAqua = Color(0xFF39C9C2);        // 💧 Bright Aqua

  static const Color freshLimeAccent = Color(0xFFA8E63B);   // 🍃 Fresh Lime Accent

  static const Color softMint = Color(0xFFDDF5EC);          // 🌿 Soft Mint
  static const Color lightMintBg = Color(0xFFEFFAF5);       // 🍃 Light Mint Background

  static const Color appBackground = Color(0xFFF8FAF9);     // 🤍 70% Base Surface Color
  static const Color cardWhite = Color(0xFFFFFFFF);         // ⬜ Pure White / Cards

  static const Color primaryText = Color(0xFF1E2933);       // 🌑 Primary Text
  static const Color secondaryText = Color(0xFF667085);     // ◻️ Secondary Text
  static const Color borderDivider = Color(0xFFE5ECE9);     // Border / Divider

  static const Color softYellowAccent = Color(0xFFF6D365);  // 🌟 Soft Yellow Accent
  static const Color emergencyRed = Color(0xFFE74C3C);      // 🔴 Emergency / Alert

  // Main Gradient: #08765B -> #16A6A0 -> #39C9C2
  static const LinearGradient mainGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF08765B),
      Color(0xFF16A6A0),
      Color(0xFF39C9C2),
    ],
    stops: [0.0, 0.55, 1.0],
  );

  // Brand Accent Gradient: #08765B -> #A8E63B -> #39C9C2
  static const LinearGradient brandAccentGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFF08765B),
      Color(0xFFA8E63B),
      Color(0xFF39C9C2),
    ],
  );

  static const LinearGradient mintCardGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFEFFAF5),
      Color(0xFFDDF5EC),
    ],
  );
}
