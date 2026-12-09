import 'package:flutter/material.dart';
import 'package:pinjam_yuk/screens/main_navigation_screen.dart';
import 'package:pinjam_yuk/state/app_controller.dart';
import 'package:pinjam_yuk/theme/app_theme.dart';

void main() {
  runApp(const PinjamYukApp());
}

class PinjamYukApp extends StatefulWidget {
  const PinjamYukApp({super.key});

  @override
  State<PinjamYukApp> createState() => _PinjamYukAppState();
}

class _PinjamYukAppState extends State<PinjamYukApp> {
  final AppController _controller = AppController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return MaterialApp(
          title: 'PinjamYuk',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _controller.themeMode,
          home: MainNavigationScreen(controller: _controller),
        );
      },
    );
  }
}
