import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/arena_assets.dart';
import '../../../core/arena_colors.dart';
import '../../../shared/status_bar.dart';
import 'socials_hero_section.dart';
import 'socials_main_content.dart';

class SocialsCanvas extends StatelessWidget {
  const SocialsCanvas({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        Positioned.fill(child: ColoredBox(color: ArenaColors.deepViolet)),
        Positioned(top: 0, left: 0, right: 0, child: ArenaStatusBar()),
        Positioned(
          top: 43,
          left: 0,
          right: 0,
          height: 332,
          child: SocialsHeroSection(),
        ),
        Positioned(
          top: 63,
          left: 24,
          width: 35,
          height: 35,
          child: _LogoMark(),
        ),
        Positioned(
          top: 67,
          left: 278,
          width: 73,
          height: 28,
          child: _IccLogo(),
        ),
        Positioned(
          top: 375,
          left: 0,
          width: 375,
          height: 563,
          child: SocialsMainContent(),
        ),
      ],
    );
  }
}

class _LogoMark extends StatelessWidget {
  const _LogoMark();

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(ArenaAssets.logoMark, fit: BoxFit.contain);
  }
}

class _IccLogo extends StatelessWidget {
  const _IccLogo();

  @override
  Widget build(BuildContext context) {
    return Image.asset(ArenaAssets.iccLogo, fit: BoxFit.contain);
  }
}
