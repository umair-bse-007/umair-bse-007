import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData appTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    primaryColor: Color(0xFFF97316),
    scaffoldBackgroundColor: Color(0xFF121212),
    colorScheme: ColorScheme.dark(
      primary: Color(0xFFF97316),
      secondary: Color(0xFF38BDF8),
      surface: Color(0xFF1E1E2E),
    ),
    textTheme: GoogleFonts.montserratTextTheme(
      TextTheme(
        headlineSmall: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFF5F5F5)),
        bodyLarge: TextStyle(fontSize: 16, color: Color(0xFFF5F5F5)),
        bodyMedium: TextStyle(fontSize: 14, color: Color(0xFFB0B3B8)),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      titleTextStyle: GoogleFonts.montserrat(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Color(0xFFF5F5F5),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Color(0xFFF5F5F5),
        backgroundColor: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 0,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Color(0xFF1E1E2E),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Color(0xFF38BDF8), width: 2),
      ),
      labelStyle: TextStyle(color: Color(0xFFB0B3B8)),
      prefixIconColor: Color(0xFFB0B3B8),
    ),
    cardTheme: CardTheme(
      color: Color(0xFF1E1E2E),
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}