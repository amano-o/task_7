import 'package:flutter/material.dart';

class Themes {
  final ThemeData light = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(primary: Colors.white),
    appBarTheme: AppBarTheme(backgroundColor: Colors.green),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: Colors.purple,
      unselectedItemColor: Colors.grey,
    ),
  );
  final ThemeData dark = ThemeData(
    scaffoldBackgroundColor: Colors.black,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(primary: Colors.black),
    appBarTheme: AppBarTheme(backgroundColor: Colors.black),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.grey,
    ),
  );
}
