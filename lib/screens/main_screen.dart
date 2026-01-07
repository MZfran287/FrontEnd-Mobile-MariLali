import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/navigation_provider.dart';
import 'home_screen.dart';
import 'explore_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationProvider>();

    final pages = const [
      HomeScreen(),
      ExploreScreen(),
      Placeholder(), // Planner
      Placeholder(), // History
      Placeholder(), // Profile
    ];

    return Scaffold(
      body: IndexedStack(
        index: nav.currentIndex,
        children: pages,
      ),
      bottomNavigationBar: _bottomBar(context, nav),
      floatingActionButton: _centerButton(context, nav),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  // ================= BOTTOM BAR =================
  Widget _bottomBar(BuildContext context, NavigationProvider nav) {
    return Container(
      height: 64,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE0E0E0)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home, 0, nav),
          _navItem(Icons.explore, 1, nav),
          const SizedBox(width: 40),
          _navItem(Icons.history, 3, nav),
          _navItem(Icons.person, 4, nav),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, int index, NavigationProvider nav) {
    final isActive = nav.currentIndex == index;

    return IconButton(
      onPressed: () => nav.setIndex(index),
      icon: Icon(
        icon,
        size: 26,
        color: isActive ? const Color(0xFF0096D6) : Colors.grey,
      ),
    );
  }

  // ================= CENTER BUTTON =================
  Widget _centerButton(BuildContext context, NavigationProvider nav) {
    return SizedBox(
      height: 64,
      width: 64,
      child: FloatingActionButton(
        backgroundColor: const Color(0xFF0096D6),
        elevation: 4,
        onPressed: () => nav.setIndex(2),
        child: const Icon(
          Icons.flight_takeoff,
          size: 30,
          color: Colors.white,
        ),
      ),
    );
  }
}
