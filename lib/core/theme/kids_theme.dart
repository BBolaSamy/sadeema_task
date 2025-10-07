import 'package:flutter/material.dart';

/// Kids-themed design system with playful colors, typography, and spacing
class KidsTheme {
  // Color Palette
  static const Color primary = Color(0xFF6C63FF); // Indigo
  static const Color secondary = Color(0xFFFFB703); // Sun yellow
  static const Color tertiary = Color(0xFF29B6F6); // Sky blue
  static const Color success = Color(0xFF34C759);
  static const Color danger = Color(0xFFFF3B30);
  static const Color background = Color(0xFFF8FAFF);
  static const Color surface = Color(0xFFFFFFFF);
  
  // Gradients
  static const LinearGradient indigoToSky = LinearGradient(
    colors: [primary, tertiary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient sunset = LinearGradient(
    colors: [secondary, Color(0xFFFF6F61)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Spacing Scale
  static const double space4 = 4.0;
  static const double space8 = 8.0;
  static const double space12 = 12.0;
  static const double space16 = 16.0;
  static const double space24 = 24.0;
  static const double space32 = 32.0;
  
  // Border Radius
  static const double radius12 = 12.0;
  static const double radius16 = 16.0;
  static const double radius24 = 24.0;
  
  // Animation Durations
  static const Duration microAnimation = Duration(milliseconds: 180);
  static const Duration regularAnimation = Duration(milliseconds: 280);
  static const Duration emphaticAnimation = Duration(milliseconds: 420);
  
  // Animation Curves
  static const Curve fastOutSlowIn = Curves.fastOutSlowIn;
  static const Curve easeInOutCubic = Curves.easeInOutCubic;
  
  // Typography
  static const String displayFont = 'Nunito';
  static const String bodyFont = 'Inter';
  
  // Tap Target Size
  static const double minTapTarget = 48.0;
  
  // Shadows
  static List<BoxShadow> get softShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];
  
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];
  
  // Dark Mode Colors
  static const Color darkPrimary = Color(0xFF7C4DFF);
  static const Color darkSecondary = Color(0xFFFFC107);
  static const Color darkTertiary = Color(0xFF40C4FF);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
}

/// Kids-themed Material 3 color scheme
class KidsColorScheme {
  static ColorScheme light = const ColorScheme.light(
    primary: KidsTheme.primary,
    secondary: KidsTheme.secondary,
    tertiary: KidsTheme.tertiary,
    surface: KidsTheme.surface,
    background: KidsTheme.background,
    error: KidsTheme.danger,
    onPrimary: Colors.white,
    onSecondary: Colors.black,
    onTertiary: Colors.white,
    onSurface: Color(0xFF1A1A1A),
    onBackground: Color(0xFF1A1A1A),
    onError: Colors.white,
  );
  
  static ColorScheme dark = const ColorScheme.dark(
    primary: KidsTheme.darkPrimary,
    secondary: KidsTheme.darkSecondary,
    tertiary: KidsTheme.darkTertiary,
    surface: KidsTheme.darkSurface,
    background: KidsTheme.darkBackground,
    error: KidsTheme.danger,
    onPrimary: Colors.white,
    onSecondary: Colors.black,
    onTertiary: Colors.white,
    onSurface: Colors.white,
    onBackground: Colors.white,
    onError: Colors.white,
  );
}

/// Kids-themed text styles
class KidsTextStyles {
  static const TextStyle displayLarge = TextStyle(
    fontFamily: KidsTheme.displayFont,
    fontSize: 32,
    fontWeight: FontWeight.bold,
    height: 1.2,
  );
  
  static const TextStyle displayMedium = TextStyle(
    fontFamily: KidsTheme.displayFont,
    fontSize: 28,
    fontWeight: FontWeight.bold,
    height: 1.2,
  );
  
  static const TextStyle displaySmall = TextStyle(
    fontFamily: KidsTheme.displayFont,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );
  
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: KidsTheme.displayFont,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );
  
  static const TextStyle headlineMedium = TextStyle(
    fontFamily: KidsTheme.displayFont,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );
  
  static const TextStyle headlineSmall = TextStyle(
    fontFamily: KidsTheme.displayFont,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );
  
  static const TextStyle titleLarge = TextStyle(
    fontFamily: KidsTheme.bodyFont,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );
  
  static const TextStyle titleMedium = TextStyle(
    fontFamily: KidsTheme.bodyFont,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );
  
  static const TextStyle titleSmall = TextStyle(
    fontFamily: KidsTheme.bodyFont,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );
  
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: KidsTheme.bodyFont,
    fontSize: 16,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: KidsTheme.bodyFont,
    fontSize: 14,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontFamily: KidsTheme.bodyFont,
    fontSize: 12,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );
  
  static const TextStyle labelLarge = TextStyle(
    fontFamily: KidsTheme.bodyFont,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );
  
  static const TextStyle labelMedium = TextStyle(
    fontFamily: KidsTheme.bodyFont,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );
  
  static const TextStyle labelSmall = TextStyle(
    fontFamily: KidsTheme.bodyFont,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );
}
