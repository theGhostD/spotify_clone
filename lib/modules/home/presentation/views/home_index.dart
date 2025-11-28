import 'package:flutter/material.dart';
import 'package:spotify_clone/config/themes/themes.dart';
import 'package:spotify_clone/modules/home/presentation/views/homepage.dart';
import 'package:spotify_clone/modules/home/presentation/views/search_page.dart';
import 'package:spotify_clone/modules/home/presentation/views/your_library.dart';

class HomeIndex extends StatefulWidget {
  const HomeIndex({super.key});

  @override
  State<HomeIndex> createState() => _HomeIndexState();
}

class _HomeIndexState extends State<HomeIndex> {
  int _selectedIndex = 0;

  void setSelectedIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Widget> screenList = [Homepage(), SearchPage(), YourLibrary()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body: screenList[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: AppColors.textSecondary,
        unselectedItemColor: AppColors.backgroundSecondary,
        backgroundColor: AppColors.textTertiary,

        elevation: 0,
        onTap: setSelectedIndex,
        currentIndex: _selectedIndex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_2),
            label: 'Your Library',
          ),
        ],
      ),
    );
  }
}
