import 'package:flutter/material.dart';
import 'package:lets_theme/lets_theme.dart';
import 'package:theme_change_app/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LetsTheme(
      light: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      dark: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialMode: ThemeMode.light, // default mode
      builder: (lightTheme, darkTheme) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Theme Switcher App',
          theme: lightTheme,
          darkTheme: darkTheme,
          home: const HomeScreen(),
        );
      },
    );
  }
}
