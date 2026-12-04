import 'package:flutter/material.dart';

class CarviaColors {
  const CarviaColors._();

  static const Color canvas = Color(0xFFF7F7F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color studioBg = Color(0xFFF4F4F6);
  static const Color ink = Color(0xFF111111);
  static const Color navPill = Color(0xFF141414);
  static const Color inkAccent = Color(0xFF2E2E30);
  static const Color muted = Color(0xFF7A7A7A);
  static const Color subtle = Color(0xFF8E8E93);
  static const Color border = Color(0xFFEAEAEA);
  static const Color chipBorder = Color(0xFFE8E8EA);
  static const Color heartActive = Color(0xFFE54837);
  static const Color starGold = Color(0xFFF5B400);
  static const Color amberGlow = Color(0xFFF4A950);
  static const Color modalScrim = Color(0x59000000);
}

class CarviaTheme {
  const CarviaTheme._();

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: CarviaColors.canvas,
        colorScheme: const ColorScheme.light(
          primary: CarviaColors.ink,
          onPrimary: Colors.white,
          surface: CarviaColors.surface,
          onSurface: CarviaColors.ink,
          outline: CarviaColors.border,
        ),
        textTheme: const TextTheme(
          displaySmall: TextStyle(
            color: CarviaColors.ink,
            fontSize: 32,
            fontWeight: FontWeight.w700,
            letterSpacing: -1.0,
            height: 1.1,
          ),
          headlineSmall: TextStyle(
            color: CarviaColors.ink,
            fontSize: 25,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.6,
            height: 1.15,
          ),
          titleLarge: TextStyle(
            color: CarviaColors.ink,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
          ),
          titleMedium: TextStyle(
            color: CarviaColors.ink,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
          bodyMedium: TextStyle(
            color: CarviaColors.ink,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.4,
          ),
          bodySmall: TextStyle(
            color: CarviaColors.muted,
            fontSize: 12.5,
            fontWeight: FontWeight.w400,
            height: 1.4,
          ),
        ),
      );

  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 20,
      offset: Offset(0, 6),
    ),
  ];

  static const List<BoxShadow> subtleButtonShadow = [
    BoxShadow(
      color: Color(0x12000000),
      blurRadius: 10,
      offset: Offset(0, 3),
    ),
  ];

  static const List<BoxShadow> navShadow = [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 24,
      offset: Offset(0, 10),
    ),
  ];
}
