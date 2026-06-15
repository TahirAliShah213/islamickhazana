
import 'package:flutter/material.dart';

import '../../widgets/bottom_nav.dart';
import 'features/home/WazuScreen.dart';
import 'features/home/allah_name_screen.dart';
import 'features/home/home_screen.dart';
import 'features/home/namaz_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {

  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const NamazScreen(),
    const WazuScreen(),
    const AllahNamesScreen(),

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: _screens[_selectedIndex],

      bottomNavigationBar: HomeBottomNav(
        selectedIndex: _selectedIndex,
        onChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),

    );
  }
}