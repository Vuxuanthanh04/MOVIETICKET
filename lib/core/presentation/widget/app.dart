import 'package:flutter/material.dart';
import 'app_drawer.dart';
import 'customer_bottom_nav.dart';

class MainScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final int bottomNavIndex;

  const MainScaffold({
    super.key,
    required this.title,
    required this.body,
    required this.bottomNavIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), centerTitle: true),
      drawer: const AppDrawer(),
      bottomNavigationBar: CustomerBottomNav(initialIndex: bottomNavIndex),
      body: body,
    );
  }
}

