import 'package:flutter/material.dart';
import 'package:taskmanagement/ui/screens/task_list_screen.dart';

class MainBottomNavScreen extends StatefulWidget {
  const MainBottomNavScreen({super.key});

  @override
  State<MainBottomNavScreen> createState() => _MainBottomNavScreenState();
}

class _MainBottomNavScreenState extends State<MainBottomNavScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = const [
    TaskListScreen(status: 'New', showSummary: true),
    TaskListScreen(status: 'Progress'),
    TaskListScreen(status: 'Completed'),
    TaskListScreen(status: 'Canceled'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'New'),
          BottomNavigationBarItem(icon: Icon(Icons.access_time_filled), label: 'Progress'),
          BottomNavigationBarItem(icon: Icon(Icons.check_circle_outline), label: 'Completed'),
          BottomNavigationBarItem(icon: Icon(Icons.cancel_outlined), label: 'Canceled'),
        ],
      ),
    );
  }
}
