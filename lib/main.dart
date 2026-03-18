import 'package:flutter/material.dart';
import 'package:task_7/home.dart';
import 'package:task_7/themes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Themes().light,
      darkTheme: Themes().dark,
      themeMode: ThemeMode.system,
      home: Home(),
    );
  }
}
