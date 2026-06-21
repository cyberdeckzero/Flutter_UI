import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/arena_assets.dart';
import '../../../core/arena_colors.dart';
import '../../../shared/glow.dart';
import '../../../shared/gradient_text.dart';
import '../../../shared/section_button.dart';

class SocialsHeroSection extends StatelessWidget {
  const SocialsHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        const Positioned.fill(
          child: ColoredBox(color: ArenaColors.heroBgLayer1),
        ),
        Positioned.fill(
          child: Image.asset(
            SocialsAssets.heroPatternTile,
            repeat: ImageRepeat.repeat,
            fit: BoxFit.none,
            opacity: const AlwaysStoppedAnimation(0.18),
          ),
        ),
        const Positioned.fill(
          child: ColoredBox(color: ArenaColors.deepViolet),
        ),
        const Positioned(
          left: 90,
          top: -167,
          width: 480,
          height: 521,
          child: HeroGlow(),
        ),
        Positioned(
          left: -60,
          top: 57.5,
          width: 250,
          height: 250,
          child: SvgPicture.asset(SocialsAssets.heroStar, fit: BoxFit.contain),
        ),
        const Positioned(
          left: 24,
          top: 181,
          width: 316,
          child: GradientText(
            'Socials',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'BebasNeue',
              fontSize: 64,
              height: 0.95,
              letterSpacing: 0,
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white, Color(0xFFAF31E5)],
            ),
          ),
        ),
        const Positioned(
          left: 24,
          top: 260,
          width: 215,
          height: 45,
          child: SectionButton(label: 'Share'),
        ),
        // Bottom gradient border
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              widthFactor: 0.80,
              child: Container(
                height: 2.5,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Color(0x005F5792),
                      Color(0x668C82C8),
                      Color(0xFFE0D8FF),
                      Color(0x668C82C8),
                      Color(0x005F5792),
                    ],
                    stops: [0.0, 0.18, 0.5, 0.82, 1.0],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
