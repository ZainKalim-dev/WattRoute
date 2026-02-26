import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    // 🔹 Primary accent color
    primaryColor: const Color(0xFF00BFA5),

    // 🔹 Scaffold background color → #162628
    scaffoldBackgroundColor: const Color(0xFF162628),

    // 🔹 Color scheme
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF00BFA5),
      brightness: Brightness.dark,
      primary: const Color(0xFF00BFA5),
      secondary: const Color(0xFF00A896),
    ),

    // 🔹 Text theme (all white)
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontFamily: 'raleway', color: Colors.white),
      displayMedium: TextStyle(fontFamily: 'raleway', color: Colors.white),
      displaySmall: TextStyle(fontFamily: 'raleway', color: Colors.white),
      headlineLarge: TextStyle(fontFamily: 'raleway', color: Colors.white),
      headlineMedium: TextStyle(fontFamily: 'raleway', color: Colors.white),
      headlineSmall: TextStyle(fontFamily: 'raleway', color: Colors.white),
      titleLarge: TextStyle(fontFamily: 'raleway', color: Colors.white),
      titleMedium: TextStyle(fontFamily: 'Poppinsm', color: Colors.white),
      titleSmall: TextStyle(fontFamily: 'Poppinsm', color: Colors.white),
      bodyLarge: TextStyle(fontFamily: 'Poppinsr', color: Colors.white),
      bodyMedium: TextStyle(fontFamily: 'Poppinsr', color: Colors.white),
      bodySmall: TextStyle(fontFamily: 'Poppinsr', color: Colors.white),
      labelLarge: TextStyle(fontFamily: 'raleway', color: Colors.white),
      labelMedium: TextStyle(fontFamily: 'Poppinsm', color: Colors.white),
      labelSmall: TextStyle(fontFamily: 'Poppinsr', color: Colors.white),
    ),

    // 🔹 ElevatedButton theme (match bg color #162628)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF162628), // button bg
        foregroundColor: Colors.white, // button text
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    ),

    // 🔹 AppBar theme
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF162628),
      elevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'raleway',
        fontSize: 20,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),

    // // 🔹 Card theme
    // cardTheme: const CardTheme(
    //   color: Color(0xFF162628),
    //   shadowColor: Colors.black38,
    //   elevation: 4,
    //   shape: RoundedRectangleBorder(
    //     borderRadius: BorderRadius.all(Radius.circular(12)),
    //   ),
    // ),

    // 🔹 InputDecoration theme (TextFields)
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF162628),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: const BorderSide(color: Colors.white, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: const BorderSide(color: Colors.white, width: 1),
      ),
      hintStyle: const TextStyle(color: Colors.white70, fontFamily: 'raleway'),
      labelStyle: const TextStyle(color: Colors.white, fontFamily: 'raleway'),
    ),

    // 🔹 Cursor color (TextFields)
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Colors.white,
      selectionColor: Colors.white24,
      selectionHandleColor: Colors.white,
    ),
  );

  // Light theme placeholder
  static final ThemeData lightTheme = ThemeData.light().copyWith();
}
