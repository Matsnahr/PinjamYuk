import 'package:flutter/material.dart';
import 'package:pinjam_yuk/screens/main_navigation_screen.dart';
import 'package:pinjam_yuk/theme/app_theme.dart';

void main() {
  runApp(const PinjamYukApp());
}

class PinjamYukApp extends StatelessWidget {
  const PinjamYukApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PinjamYuk',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainNavigationScreen(),
    );
  }
}
