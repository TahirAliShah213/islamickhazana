import 'package:flutter/material.dart';

class HomeBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const HomeBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBarTheme(
      data: NavigationBarThemeData(
        backgroundColor: Colors.grey[900], // dark grey
        labelTextStyle: MaterialStateProperty.all(
          const TextStyle(color: Colors.white), // white label
        ),
        indicatorColor: Colors.white24, // optional: highlight color
        iconTheme: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return const IconThemeData(color: Colors.white);
          }
          return const IconThemeData(color: Colors.white70);
        }),
      ),
      child: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: onChanged,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book),
            label: "Duas",
          ),
          NavigationDestination(
            icon: Icon(Icons.mosque),
            label: "Namaz",
          ),
          NavigationDestination(
            icon: Icon(Icons.water_drop),
            label: "Wazu",
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome),
            label: "99 Names",
          ),
        ],
      ),
    );
  }
}