import 'package:flutter/material.dart';

/// Central UI Showcase — Blue / White / Red design system.
class AppColors {
  static const blue = Color(0xFF1E40AF);
  static const blue2 = Color(0xFF2563EB);
  static const blueDark = Color(0xFF102A6B);
  static const red = Color(0xFFD32F2F);
  static const red2 = Color(0xFFC62828);
  static const navy = Color(0xFF0F2A5E);
  static const ink = Color(0xFF132244);
  static const muted = Color(0xFF8A93A6);
  static const line = Color(0xFFE3E8F2);
  static const bg = Color(0xFFEEF1F7);
  static const field = Color(0xFFF5F7FC);
  static const ok = Color(0xFF16A34A);

  static const headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [blueDark, blue, red2],
  );

  static const buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [blue, blue2],
  );
}

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.bg,
    fontFamily: 'Roboto',
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.blue2,
      primary: AppColors.blue2,
    ),
    datePickerTheme: const DatePickerThemeData(
      backgroundColor: Colors.white,
    ),
  );
}
