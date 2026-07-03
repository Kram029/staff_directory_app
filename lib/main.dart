// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/users_screen.dart';

// Design tokens for the app
class AppColors {
  static const ink = Color(0xFF1F2A44); // primary / AppBar
  static const amber = Color(0xFFF2A65A); // accent / FAB / refresh
  static const background = Color(0xFFF6F7FB);
  static const card = Color(0xFFFFFFFF);
  static const muted = Color(0xFF6B7280);
  static const danger = Color(0xFFE0563F);
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Staff Directory',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.ink,
          primary: AppColors.ink,
          secondary: AppColors.amber,
          surface: AppColors.card,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.ink,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
            color: Colors.white,
          ),
        ),
        textTheme: const TextTheme(
          titleMedium: TextStyle(fontWeight: FontWeight.w700),
          bodyMedium: TextStyle(color: AppColors.muted),
        ),
      ),
      home: const UsersScreen(),
    );
  }
}