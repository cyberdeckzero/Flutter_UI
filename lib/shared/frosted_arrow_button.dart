import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/arena_assets.dart';

/// Frosted-glass style arrow button used in feature tiles.
class FrostedArrowButton extends StatelessWidget {
  const FrostedArrowButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 22,
      decoration: BoxDecoration(
        color: const Color(0x33D9D9D9),
        borderRadius: BorderRadius.circular(15),
      ),
      alignment: Alignment.center,
      child: SvgPicture.string(
        ArenaAssets.arrowSvg,
        width: 14,
        height: 14,
        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
      ),
    );
  }
}
