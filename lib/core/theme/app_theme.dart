import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    textTheme: GoogleFonts.merriweatherTextTheme(ThemeData.light().textTheme),
    colorScheme: const ColorScheme.light(primary: Colors.black),
  );

  static final darkTheme = ThemeData(
    scaffoldBackgroundColor: Colors.black,
    textTheme: GoogleFonts.merriweatherTextTheme(ThemeData.dark().textTheme),
    colorScheme: const ColorScheme.light(primary: Colors.white),
  );
}
