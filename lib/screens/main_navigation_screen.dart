import 'package:flutter/material.dart';
import 'package:pinjam_yuk/screens/catalog_screen.dart';
import 'package:pinjam_yuk/screens/home_screen.dart';
import 'package:pinjam_yuk/screens/orders_screen.dart';
import 'package:pinjam_yuk/screens/profile_screen.dart';
import 'package:pinjam_yuk/state/app_controller.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';
import 'package:pinjam_yuk/widgets/app_bottom_nav_bar.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({
    super.key,
    this.controller,
  });

  final AppController? controller;

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  AppController? _ownedController;
  int _currentIndex = 0;

  AppController get _controller =>
      widget.controller ?? (_ownedController ??= AppController());

  @override
  void dispose() {
    _ownedController?.dispose();
    super.dispose();
  }

  void _onTabSelected(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final controller = _controller;

    return Scaffold(
      backgroundColor: c.background,
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(
            controller: controller,
            onNavigateTab: _onTabSelected,
          ),
          CatalogScreen(
            controller: controller,
            onNavigateTab: _onTabSelected,
          ),
          OrdersScreen(
            controller: controller,
            onNavigateTab: _onTabSelected,
          ),
          ProfileScreen(
            controller: controller,
            onNavigateTab: _onTabSelected,
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabSelected,
      ),
    );
  }
}
