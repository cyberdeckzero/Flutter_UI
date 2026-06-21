import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/arena_assets.dart';
import '../../../core/arena_colors.dart';
import '../../../shared/status_bar.dart';
import 'schedule_hero_section.dart';
import 'schedule_main_content.dart';

class ScheduleCanvas extends StatelessWidget {
  const ScheduleCanvas({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        // Full-screen background
        Positioned.fill(child: ColoredBox(color: ArenaColors.deepViolet)),

        // Status bar
        Positioned(top: 0, left: 0, right: 0, child: ArenaStatusBar()),

        // Hero section
        const Positioned(
          top: 43,
          left: 0,
          right: 0,
          height: 332,
          child: ScheduleHeroSection(),
        ),

        // Header icons
        Positioned(
          top: 63,
          left: 24,
          width: 35,
          height: 35,
          child: SvgPicture.asset(ArenaAssets.logoMark, fit: BoxFit.contain),
        ),
        Positioned(
          top: 67,
          left: 278,
          width: 73,
          height: 28,
          child: Image.asset(ArenaAssets.iccLogo, fit: BoxFit.contain),
        ),

        // Main content
        const Positioned(
          top: 376,
          left: 0,
          right: 0,
          bottom: 0,
          child: ScheduleMainContent(),
        ),
      ],
    );
  }
}
