import 'package:artgallery/pages/bottom_screen/exhibitions_screen.dart';
import 'package:artgallery/pages/bottom_screen/explore_screen.dart';
import 'package:artgallery/pages/bottom_screen/home_screen.dart';
import 'package:artgallery/pages/bottom_screen/profile_screen.dart';
import 'package:artgallery/pages/bottom_screen/gallery_components.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 42,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        titleSpacing: 8,
        title: const Text(
          'AGMS Mobile',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () => setState(() => _selectedTab = 3),
            style: TextButton.styleFrom(
              foregroundColor: galleryMuted,
              textStyle: const TextStyle(fontSize: 10),
            ),
            child: const Text('User'),
          ),
          const SizedBox(width: 2),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: galleryLine),
        ),
      ),
      body: IndexedStack(
        index: _selectedTab,
        children: const [
          HomeScreen(),
          ExploreScreen(),
          ExhibitionsScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (index) => setState(() => _selectedTab = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: galleryBrown,
        unselectedItemColor: galleryMuted,
        selectedFontSize: 9,
        unselectedFontSize: 9,
        iconSize: 17,
        elevation: 4,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Exhibitions',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
