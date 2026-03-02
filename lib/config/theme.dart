import 'package:flutter/material.dart';
import '../theme/app_color.dart';

class AppTheme {
  // 浅色主题
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: MedicalColors.themePrimary,
    scaffoldBackgroundColor: MedicalColors.bgColorPage,
    
    colorScheme: const ColorScheme.light(
      primary: MedicalColors.themePrimary,
      secondary: MedicalColors.themePrimaryLight,
      error: MedicalColors.colorError,
      surface: MedicalColors.bgColor,
      onPrimary: MedicalColors.textColorInverse,
      onSecondary: MedicalColors.textColorInverse,
      onSurface: MedicalColors.textColor,
      onError: MedicalColors.textColorInverse,
    ),
    
    appBarTheme: const AppBarTheme(
      backgroundColor: MedicalColors.themePrimary,
      foregroundColor: MedicalColors.textColorInverse,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: MedicalColors.textColorInverse,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),
    
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MedicalRadius.lg),
        side: const BorderSide(
          color: MedicalColors.borderColor,
          width: 1,
        ),
      ),
      color: MedicalColors.bgColor,
    ),
    
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: MedicalColors.themePrimary,
        foregroundColor: MedicalColors.textColorInverse,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MedicalRadius.md),
        ),
      ),
    ),
    
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: MedicalColors.bgColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MedicalRadius.md),
        borderSide: const BorderSide(color: MedicalColors.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MedicalRadius.md),
        borderSide: const BorderSide(color: MedicalColors.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MedicalRadius.md),
        borderSide: const BorderSide(color: MedicalColors.themePrimary, width: 2),
      ),
    ),
    
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: MedicalColors.textColor),
      displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, color: MedicalColors.textColor),
      displaySmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: MedicalColors.textColor),
      headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: MedicalColors.textColor),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: MedicalColors.textColor),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: MedicalColors.textColor),
      bodyLarge: TextStyle(fontSize: 16, color: MedicalColors.textColor),
      bodyMedium: TextStyle(fontSize: 14, color: MedicalColors.textColorSecondary),
      bodySmall: TextStyle(fontSize: 12, color: MedicalColors.textColorTertiary),
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: MedicalColors.textColor),
    ),
  );
  
  
  // 深色主题
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: MedicalColorsDark.themePrimary,
    scaffoldBackgroundColor: MedicalColorsDark.bgColorPage,
    
    colorScheme: const ColorScheme.dark(
      primary: MedicalColorsDark.themePrimary,
      secondary: MedicalColorsDark.themePrimaryLight,
      error: MedicalColorsDark.colorError,
      surface: MedicalColorsDark.bgColor,
      onPrimary: MedicalColorsDark.textColorInverse,
      onSecondary: MedicalColorsDark.textColorInverse,
      onSurface: MedicalColorsDark.textColor,
      onError: MedicalColorsDark.textColorInverse,
    ),
    
    appBarTheme: const AppBarTheme(
      backgroundColor: MedicalColorsDark.themePrimary,
      foregroundColor: MedicalColorsDark.textColorInverse,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: MedicalColorsDark.textColorInverse,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),
    
    cardTheme: CardThemeData(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MedicalRadius.lg),
        side: const BorderSide(
          color: MedicalColorsDark.borderColor,
          width: 1,
        ),
      ),
      color: MedicalColorsDark.bgColor,
    ),
    
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: MedicalColorsDark.themePrimary,
        foregroundColor: MedicalColorsDark.textColorInverse,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MedicalRadius.md),
        ),
      ),
    ),
    
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: MedicalColorsDark.bgColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MedicalRadius.md),
        borderSide: const BorderSide(color: MedicalColorsDark.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MedicalRadius.md),
        borderSide: const BorderSide(color: MedicalColorsDark.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MedicalRadius.md),
        borderSide: const BorderSide(color: MedicalColorsDark.themePrimary, width: 2),
      ),
    ),
    
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: MedicalColorsDark.textColor),
      displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, color: MedicalColorsDark.textColor),
      displaySmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: MedicalColorsDark.textColor),
      headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: MedicalColorsDark.textColor),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: MedicalColorsDark.textColor),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: MedicalColorsDark.textColor),
      bodyLarge: TextStyle(fontSize: 16, color: MedicalColorsDark.textColor),
      bodyMedium: TextStyle(fontSize: 14, color: MedicalColorsDark.textColorSecondary),
      bodySmall: TextStyle(fontSize: 12, color: MedicalColorsDark.textColorTertiary),
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: MedicalColorsDark.textColor),
    ),
  );
}
