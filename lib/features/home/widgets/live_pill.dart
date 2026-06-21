import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';

class LivePill extends StatelessWidget {
  const LivePill({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 26.3,
      padding: const EdgeInsets.symmetric(horizontal: 24.6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0D0D0D), Color(0x170D0D0D)],
        ),
        border: Border.all(color: ArenaColors.accentBlue, width: 0.98),
        borderRadius: BorderRadius.circular(100),
      ),
      child: const Text(
        'LIVE',
        style: TextStyle(
          color: Colors.white,
          fontFamily: 'BebasNeue',
          fontSize: 16.43,
          height: 1,
        ),
      ),
    );
  }
}
