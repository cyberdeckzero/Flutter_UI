import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/arena_assets.dart';

/// Status bar widget shared by the Socials and Schedule screens.
class ArenaStatusBar extends StatelessWidget {
  const ArenaStatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 375,
      height: 43.33595657348633,
      decoration: const BoxDecoration(
        color: Color(0xFF151621),
        border: Border(bottom: BorderSide(color: Color(0xFF181925))),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 16,
            top: 16.12345314025879,
            width: 28.42616844177246,
            height: 11.0888671875,
            child: SvgPicture.asset(
              SocialsAssets.statusLeft,
              width: 28.42616844177246,
              height: 11.0888671875,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            left: 292.3387145996094,
            top: 16,
            width: 66.6612548828125,
            height: 11.336018562316895,
            child: SvgPicture.asset(
              SocialsAssets.statusRight,
              width: 66.6612548828125,
              height: 11.336018562316895,
              fit: BoxFit.fill,
            ),
          ),
        ],
      ),
    );
  }
}
