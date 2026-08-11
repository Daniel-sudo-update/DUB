import 'package:flutter/material.dart';
import '../constants/game_constants.dart';

/// App theme configuration
class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: const Color(AppColors.primaryCyan),
      scaffoldBackgroundColor: const Color(AppColors.background),
      colorScheme: const ColorScheme.dark(
        primary: Color(AppColors.primaryCyan),
        secondary: Color(AppColors.secondaryOrange),
        tertiary: Color(AppColors.rarePurple),
        surface: Color(AppColors.surface),
        error: Color(AppColors.error),
        onPrimary: Colors.black,
        onSecondary: Colors.white,
        onSurface: Color(AppColors.textPrimary),
        onError: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(AppColors.surface),
        foregroundColor: Color(AppColors.textPrimary),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Color(AppColors.textPrimary),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      cardTheme: CardTheme(
        color: const Color(AppColors.surface),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(AppColors.primaryCyan),
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: const Color(AppColors.primaryCyan),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(AppColors.primaryCyan),
          side: const BorderSide(color: Color(AppColors.primaryCyan), width: 2),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(AppColors.surface),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(AppColors.primaryCyan)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(AppColors.textSecondary)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(AppColors.primaryCyan), width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      dialogTheme: DialogTheme(
        backgroundColor: const Color(AppColors.surface),
        titleTextStyle: const TextStyle(
          color: Color(AppColors.textPrimary),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        contentTextStyle: const TextStyle(
          color: Color(AppColors.textPrimary),
          fontSize: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: const Color(AppColors.surface),
        contentTextStyle: const TextStyle(color: Color(AppColors.textPrimary)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(AppColors.surface),
        selectedItemColor: Color(AppColors.primaryCyan),
        unselectedItemColor: Color(AppColors.textSecondary),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: Color(AppColors.primaryCyan),
        linearTrackColor: Color(AppColors.surface),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(AppColors.surface),
        thickness: 1,
      ),
      iconTheme: const IconThemeData(
        color: Color(AppColors.textPrimary),
        size: 24,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(AppColors.secondaryOrange),
        foregroundColor: Colors.white,
        elevation: 4,
      ),
    );
  }

  /// Gradient for main tap area
  static const LinearGradient tapAreaGradient = LinearGradient(
    colors: [
      Color(0xFF0B1430),
      Color(0xFF1a2f5c),
      Color(0xFF0B1430),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Gradient for premium items
  static const LinearGradient premiumGradient = LinearGradient(
    colors: [
      Color(AppColors.premiumGold),
      Color(AppColors.secondaryOrange),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Glow effect for important buttons
  static List<BoxShadow> glowEffect(Color color, {double blur = 10, double spread = 2}) {
    return [
      BoxShadow(
        color: color.withOpacity(0.5),
        blurRadius: blur,
        spreadRadius: spread,
      ),
    ];
  }

  /// Neon border decoration
  static BoxDecoration neonBorder({Color color = const Color(AppColors.primaryCyan)}) {
    return BoxDecoration(
      border: Border.all(color: color, width: 2),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.3),
          blurRadius: 8,
          spreadRadius: 1,
        ),
      ],
    );
  }
}
