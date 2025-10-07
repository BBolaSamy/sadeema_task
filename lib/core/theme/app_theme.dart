import 'package:flutter/material.dart';
import 'kids_theme.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
        colorScheme: KidsColorScheme.light,
        useMaterial3: true,
        fontFamily: KidsTheme.bodyFont,
        
        // App Bar Theme
        appBarTheme: AppBarTheme(
          backgroundColor: KidsTheme.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: KidsTextStyles.headlineMedium.copyWith(
            color: Colors.white,
          ),
        ),
        
        // Card Theme
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius24),
          ),
          color: KidsTheme.surface,
        ),
        
        // Elevated Button Theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: KidsTheme.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: KidsTheme.space24,
              vertical: KidsTheme.space12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(KidsTheme.radius24),
            ),
            textStyle: KidsTextStyles.labelLarge,
            minimumSize: const Size(0, KidsTheme.minTapTarget),
          ),
        ),
        
        // Text Button Theme
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: KidsTheme.primary,
            padding: const EdgeInsets.symmetric(
              horizontal: KidsTheme.space16,
              vertical: KidsTheme.space8,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(KidsTheme.radius16),
            ),
            textStyle: KidsTextStyles.labelLarge,
            minimumSize: const Size(0, KidsTheme.minTapTarget),
          ),
        ),
        
        // Outlined Button Theme
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: KidsTheme.primary,
            side: BorderSide(color: KidsTheme.primary),
            padding: const EdgeInsets.symmetric(
              horizontal: KidsTheme.space24,
              vertical: KidsTheme.space12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(KidsTheme.radius24),
            ),
            textStyle: KidsTextStyles.labelLarge,
            minimumSize: const Size(0, KidsTheme.minTapTarget),
          ),
        ),
        
        // Input Decoration Theme
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: KidsTheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius12),
            borderSide: BorderSide(
              color: KidsTheme.primary.withOpacity(0.2),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius12),
            borderSide: BorderSide(
              color: KidsTheme.primary.withOpacity(0.2),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius12),
            borderSide: BorderSide(
              color: KidsTheme.primary,
              width: 2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius12),
            borderSide: BorderSide(
              color: KidsTheme.danger,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: KidsTheme.space16,
            vertical: KidsTheme.space12,
          ),
          labelStyle: KidsTextStyles.bodyMedium,
          hintStyle: KidsTextStyles.bodyMedium.copyWith(
            color: Colors.grey,
          ),
        ),
        
        // Chip Theme
        chipTheme: ChipThemeData(
          backgroundColor: KidsTheme.surface,
          selectedColor: KidsTheme.primary.withOpacity(0.2),
          labelStyle: KidsTextStyles.labelMedium,
          padding: const EdgeInsets.symmetric(
            horizontal: KidsTheme.space12,
            vertical: KidsTheme.space8,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius16),
          ),
        ),
        
        // Text Theme
        textTheme: TextTheme(
          displayLarge: KidsTextStyles.displayLarge,
          displayMedium: KidsTextStyles.displayMedium,
          displaySmall: KidsTextStyles.displaySmall,
          headlineLarge: KidsTextStyles.headlineLarge,
          headlineMedium: KidsTextStyles.headlineMedium,
          headlineSmall: KidsTextStyles.headlineSmall,
          titleLarge: KidsTextStyles.titleLarge,
          titleMedium: KidsTextStyles.titleMedium,
          titleSmall: KidsTextStyles.titleSmall,
          bodyLarge: KidsTextStyles.bodyLarge,
          bodyMedium: KidsTextStyles.bodyMedium,
          bodySmall: KidsTextStyles.bodySmall,
          labelLarge: KidsTextStyles.labelLarge,
          labelMedium: KidsTextStyles.labelMedium,
          labelSmall: KidsTextStyles.labelSmall,
        ),
        
        // Scaffold Background
        scaffoldBackgroundColor: KidsTheme.background,
      );
      
  static ThemeData get dark => ThemeData(
        colorScheme: KidsColorScheme.dark,
        useMaterial3: true,
        fontFamily: KidsTheme.bodyFont,
        
        // App Bar Theme
        appBarTheme: AppBarTheme(
          backgroundColor: KidsTheme.darkPrimary,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: KidsTextStyles.headlineMedium.copyWith(
            color: Colors.white,
          ),
        ),
        
        // Card Theme
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius24),
          ),
          color: KidsTheme.darkSurface,
        ),
        
        // Elevated Button Theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: KidsTheme.darkPrimary,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: KidsTheme.space24,
              vertical: KidsTheme.space12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(KidsTheme.radius24),
            ),
            textStyle: KidsTextStyles.labelLarge,
            minimumSize: const Size(0, KidsTheme.minTapTarget),
          ),
        ),
        
        // Text Button Theme
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: KidsTheme.darkPrimary,
            padding: const EdgeInsets.symmetric(
              horizontal: KidsTheme.space16,
              vertical: KidsTheme.space8,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(KidsTheme.radius16),
            ),
            textStyle: KidsTextStyles.labelLarge,
            minimumSize: const Size(0, KidsTheme.minTapTarget),
          ),
        ),
        
        // Outlined Button Theme
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: KidsTheme.darkPrimary,
            side: BorderSide(color: KidsTheme.darkPrimary),
            padding: const EdgeInsets.symmetric(
              horizontal: KidsTheme.space24,
              vertical: KidsTheme.space12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(KidsTheme.radius24),
            ),
            textStyle: KidsTextStyles.labelLarge,
            minimumSize: const Size(0, KidsTheme.minTapTarget),
          ),
        ),
        
        // Input Decoration Theme
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: KidsTheme.darkSurface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius12),
            borderSide: BorderSide(
              color: KidsTheme.darkPrimary.withOpacity(0.2),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius12),
            borderSide: BorderSide(
              color: KidsTheme.darkPrimary.withOpacity(0.2),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius12),
            borderSide: BorderSide(
              color: KidsTheme.darkPrimary,
              width: 2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius12),
            borderSide: BorderSide(
              color: KidsTheme.danger,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: KidsTheme.space16,
            vertical: KidsTheme.space12,
          ),
          labelStyle: KidsTextStyles.bodyMedium,
          hintStyle: KidsTextStyles.bodyMedium.copyWith(
            color: Colors.grey,
          ),
        ),
        
        // Chip Theme
        chipTheme: ChipThemeData(
          backgroundColor: KidsTheme.darkSurface,
          selectedColor: KidsTheme.darkPrimary.withOpacity(0.2),
          labelStyle: KidsTextStyles.labelMedium,
          padding: const EdgeInsets.symmetric(
            horizontal: KidsTheme.space12,
            vertical: KidsTheme.space8,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(KidsTheme.radius16),
          ),
        ),
        
        // Text Theme
        textTheme: TextTheme(
          displayLarge: KidsTextStyles.displayLarge,
          displayMedium: KidsTextStyles.displayMedium,
          displaySmall: KidsTextStyles.displaySmall,
          headlineLarge: KidsTextStyles.headlineLarge,
          headlineMedium: KidsTextStyles.headlineMedium,
          headlineSmall: KidsTextStyles.headlineSmall,
          titleLarge: KidsTextStyles.titleLarge,
          titleMedium: KidsTextStyles.titleMedium,
          titleSmall: KidsTextStyles.titleSmall,
          bodyLarge: KidsTextStyles.bodyLarge,
          bodyMedium: KidsTextStyles.bodyMedium,
          bodySmall: KidsTextStyles.bodySmall,
          labelLarge: KidsTextStyles.labelLarge,
          labelMedium: KidsTextStyles.labelMedium,
          labelSmall: KidsTextStyles.labelSmall,
        ),
        
        // Scaffold Background
        scaffoldBackgroundColor: KidsTheme.darkBackground,
      );
}



