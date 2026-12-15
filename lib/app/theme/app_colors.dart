import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); 

  // Backgrounds & Surfaces
  static const Color background = Color(0xFF0D0D11);      // Deep Midnight Charcoal
  static const Color surface = Color(0xFF16161F);         // Surface Layer 1 (Cards, Search, BottomNav)
  static const Color surfaceElevated = Color(0xFF20202E); // Elevated Surface / Shimmer

  // Borders & Dividers
  static const Color border = Color(0xFF232332);          // Hairline Stroke Border

  // Brand & Highlights
  static const Color primary = Color(0xFFE50914);         // Cinema Red (Primary CTA)
  static const Color accentAmber = Color(0xFFFF9F0A);     // Neon Amber (Ratings, Bookmarks)

  // Text Hierarchy
  static const Color textPrimary = Color(0xFFFFFFFF);     // Headers & Card Titles
  static const Color textBody = Color(0xD9FFFFFF);        // Body / Synopsis (85% White)
  static const Color textSecondary = Color(0xFF8E8E93);   // Secondary Meta (Slate)

  // Status
  static const Color error = Color(0xFFE50914);

  // Gradients
  static const LinearGradient backdropFade = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x000D0D11), // rgba(13, 13, 17, 0)
      background,        // #0D0D11
    ],
  );
}