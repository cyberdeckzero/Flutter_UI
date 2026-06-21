import 'package:flutter/material.dart';

import '../../../core/arena_assets.dart';
import '../../../core/arena_colors.dart';
import 'bento_grid.dart';

class SocialsMainContent extends StatelessWidget {
  const SocialsMainContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        const Positioned.fill(child: ColoredBox(color: Colors.black)),
        Positioned.fill(
          child: Opacity(
            opacity: 0.4,
            child: Image.asset(
              SocialsAssets.mainContentBg,
              fit: BoxFit.cover,
              alignment: const Alignment(-0.55, -1),
            ),
          ),
        ),
        const Positioned.fill(
          child: ColoredBox(color: ArenaColors.deepViolet),
        ),
        const Positioned(left: 24, top: 36, width: 327, child: BentoGrid()),
      ],
    );
  }
}
