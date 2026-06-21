import 'package:flutter/material.dart';

import '../../../core/arena_assets.dart';
import '../../../shared/gradient_text.dart';

class MatchHero extends StatelessWidget {
  const MatchHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: GradientText(
            'RCB VS MI',
            style: TextStyle(
              fontFamily: 'BebasNeue',
              fontSize: 62,
              height: 0.95,
              letterSpacing: 0,
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white, Color(0xFFAF31E5)],
              stops: [0.49, 1],
            ),
          ),
        ),
        Image.asset(
          ArenaAssets.rcbLogo,
          width: 50,
          height: 50,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 10.3),
        Opacity(
          opacity: 0.8,
          child: Image.asset(
            ArenaAssets.miLogo,
            width: 50.3,
            height: 50.3,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}
