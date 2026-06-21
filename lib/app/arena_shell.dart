import 'package:flutter/material.dart';

import '../features/home/arena_home_screen.dart';
import '../features/socials/arena_socials_screen.dart';
import '../features/schedule/arena_schedule_screen.dart';

/// Shell that hosts all three screens with a bottom tab toggle for development.
class ArenaShell extends StatefulWidget {
  const ArenaShell({super.key});

  @override
  State<ArenaShell> createState() => _ArenaShellState();
}

class _ArenaShellState extends State<ArenaShell> {
  int _index = 0;

  static const _screens = [
    ArenaHomeScreen(),
    ArenaSocialsScreen(),
    ArenaScheduleScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        backgroundColor: const Color(0xFF151621),
        selectedItemColor: const Color(0xFF52B4F5),
        unselectedItemColor: Colors.white54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Socials'),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'Schedule'),
        ],
      ),
    );
  }
}
