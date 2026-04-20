import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const bg = Color(0xFF07070D);
  static const bg2 = Color(0xFF0D0D16);
  static const card = Color(0xFF111119);
  static const card2 = Color(0xFF18181F);
  static const card3 = Color(0xFF1E1E28);
  static const accent = Color(0xFF7C6EF5);
  static const accent2 = Color(0xFFF5A623);
  static const green = Color(0xFF10D4A0);
  static const red = Color(0xFFF04A5A);
  static const border = Color(0x11FFFFFF);
  static const border2 = Color(0x1EFFFFFF);
  static const text = Color(0xFFEEEEF5);
  static const text2 = Color(0xFF8888A0);
  static const text3 = Color(0xFF444458);

  // Source colors
  static const bloomberg = Color(0xFF1A7FE0);
  static const finshots = Color(0xFF00B86A);
  static const inc42 = Color(0xFFE8001C);
  static const orf = Color(0xFF00897B);
  static const diplomat = Color(0xFF8B0000);

  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: bg,
    colorScheme: const ColorScheme.dark(
      primary: accent,
      secondary: accent2,
      surface: card,
      background: bg,
    ),
    textTheme: GoogleFonts.dmSansTextTheme(
      ThemeData.dark().textTheme,
    ).apply(bodyColor: text, displayColor: text),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: card,
      selectedItemColor: accent,
      unselectedItemColor: text3,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: bg2,
      elevation: 0,
      foregroundColor: text,
    ),
    cardTheme: const CardThemeData(
      color: card,
      elevation: 0,
    ),
  );
}

class AppConstants {
  static const claudeModel = 'claude-sonnet-4-20250514';
  static const claudeApiUrl = 'https://api.anthropic.com/v1/messages';

  // Notification IDs
  static const notifMorningFlash = 1;
  static const notifUnread6am = 2;
  static const notifUnread9am = 3;
  static const notifUnread12pm = 4;
  static const notifUnread6pm = 5;
  static const notifNightFlash = 6;
  static const notifETWealth = 7;
}
