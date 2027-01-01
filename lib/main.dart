import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const KhmerBookApp());
}

class KhmerBookApp extends StatefulWidget {
  const KhmerBookApp({super.key});

  @override
  State<KhmerBookApp> createState() => _KhmerBookAppState();
}

class _KhmerBookAppState extends State<KhmerBookApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _changeTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KhmerBook',
      scrollBehavior: const _NoStretchScrollBehavior(),
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF0F2F5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1877F2),
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF18191A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1877F2),
          brightness: Brightness.dark,
        ),
      ),
      themeMode: _themeMode,
      home: LoginScreen(
        isDark: _themeMode == ThemeMode.dark,
        onThemeChange: _changeTheme,
      ),
    );
  }
}

class _NoStretchScrollBehavior extends MaterialScrollBehavior {
  const _NoStretchScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}