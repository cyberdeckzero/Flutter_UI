import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';

class MatchScore extends StatelessWidget {
  const MatchScore({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'MI',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'BebasNeue',
            fontSize: 32,
            height: 0.75,
          ),
        ),
        SizedBox(width: 4.1),
        Text(
          '176/3',
          style: TextStyle(
            color: ArenaColors.accentBlue,
            fontFamily: 'BebasNeue',
            fontSize: 32,
            height: 0.75,
          ),
        ),
      ],
    );
  }
}
