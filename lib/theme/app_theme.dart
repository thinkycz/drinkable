import 'package:flutter/material.dart';

class AppColors {
  // Pastel Palette
  static const Color matchaGreen = Color(0xFFC8E6C9);
  static const Color darkMatcha = Color(0xFF81C784);
  static const Color milkTeaBeige = Color(0xFFD7CCC8);
  static const Color strawberryPink = Color(0xFFFFCDD2);
  static const Color creamWhite = Color(0xFFFFFBF2);

  static const Color lightPink = Color(0xFFFFF0F3);
  static const Color darkPink = Color(0xFFE91E63);
  static const Color textPrimary = Color(0xFF1C1C1E);
  static const Color textSecondary = Color(0xFF8E8E93);
  static const Color background = Color(0xFFFCFCFC);
  static const Color cardBackground = Color(0xFFFFFFFF);

  static const Color primaryBlue = Color(0xFF90CAF9);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.strawberryPink,
      colorScheme: const ColorScheme.light(
        primary: AppColors.strawberryPink,
        secondary: AppColors.matchaGreen,
        surface: AppColors.cardBackground,
        background: AppColors.background,
      ),
      fontFamily: 'Nunito', // Or any rounded friendly font
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
        displayMedium: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
        bodyLarge: TextStyle(color: AppColors.textPrimary),
        bodyMedium: TextStyle(color: AppColors.textSecondary),
      ),
      cardTheme: CardTheme(
        color: AppColors.cardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: AppColors.strawberryPink.withOpacity(0.3), width: 1),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.strawberryPink,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.darkPink,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }
}
