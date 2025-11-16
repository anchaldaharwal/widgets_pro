import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final Function(int) onItemSelected;
  final int currentIndex;

  const CustomBottomNavBar({
    super.key,
    required this.onItemSelected,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onItemSelected,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.list_alt),
          label: "Complete Form",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.stacked_bar_chart),
          label: "Stepper",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.directions_walk),
          label: "Wizard",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.web),
          label: "Bottom Sheet",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.check_circle),
          label: "Cubit Form",
        ),
      ],
    );
  }
}
