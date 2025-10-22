import 'package:flutter/material.dart';
import 'package:movies_app/home_screen.dart';
import 'package:movies_app/widget/most_view_screen.dart';
import 'package:movies_app/widget/profile_screen.dart';

class BottonmNavigator extends StatefulWidget {
  const BottonmNavigator({super.key});

  @override
  State<BottonmNavigator> createState() => _BottonmNavigatorState();
}

int _currentIndex = 0;
List pages = [HomeScreen(), ProfileScreen(), HomeScreen(), NetflixMomentsApp()];

class _BottonmNavigatorState extends State<BottonmNavigator> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_currentIndex],

      // =======  الـ BottomNavigationBar  =======
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        backgroundColor: const Color(0xFF111111),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.download_outlined),
            activeIcon: Icon(Icons.download),
            label: 'Download',
          ),
        ],
      ),
    );
  }
}
