import 'package:flutter/material.dart';

import 'app/arena_shell.dart';

void main() {
  runApp(const ArenaApp());
}

class ArenaApp extends StatelessWidget {
  const ArenaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Arena',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF1B1B1D),
        fontFamily: 'Manrope',
      ),
      home: const ArenaShell(),
    );
  }
}
