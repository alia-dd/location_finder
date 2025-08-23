import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  primaryColor: Color.fromRGBO(0, 226, 193, 1),
  hintColor: Colors.black,
  colorScheme: ColorScheme.light(
    surface: Colors.white, // general background color
  ),
);

final ThemeData darkTheme = ThemeData.dark().copyWith(
  primaryColor: Colors.black,
  hintColor: Color.fromRGBO(0, 226, 193, 1),
  colorScheme: ColorScheme.light(
    surface: Colors.white, // general background color
  ),
);

/// Returns the current theme based on dark mode flag
ThemeData getCurrentTheme(bool isDarkMode) {
  return isDarkMode ? darkTheme : lightTheme;
}
