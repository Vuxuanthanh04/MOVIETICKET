import 'package:flutter/material.dart';

final Color kNeon = Color(0xFF00E5FF);
ThemeData buildAppTheme() {
  return ThemeData.dark().copyWith(
    scaffoldBackgroundColor: const Color(0xFF0F0F0F),
    colorScheme: ColorScheme.dark(primary: kNeon, secondary: kNeon),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF121212),
      elevation: 0,
    ),
    cardColor: const Color(0xFF1A1A1A),
  );
}
