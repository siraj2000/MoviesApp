import 'package:flutter/material.dart';
import 'package:movies_app/downlaod.dart';
import 'package:movies_app/home_screen.dart';
import 'package:movies_app/widget/most_view_screen.dart';
import 'package:movies_app/widget/profile_screen.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomeScreen(),
    Downlaod(),
    ProfileScreen(),
    NetflixMomentsApp(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,

        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.white),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.download, color: Colors.white),
            label: 'Download',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Colors.white),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_arrow_sharp, color: Colors.white),
            label: 'New',
          ),
        ],
      ),
    );
  }
}
