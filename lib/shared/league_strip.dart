import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/arena_assets.dart';
import '../core/arena_colors.dart';

/// Reusable league/sponsor logo carousel with dot indicators.
///
/// Used on the Home screen and Schedule screen hero sections.
class LeagueStrip extends StatefulWidget {
  const LeagueStrip({super.key});

  @override
  State<LeagueStrip> createState() => _LeagueStripState();
}

class _LeagueStripState extends State<LeagueStrip> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  static const double _scale = 1.18;

  final List<Widget> slides = [
    Image.asset(
      ArenaAssets.iccLogo,
      width: 75 * _scale,
      height: 29 * _scale,
      fit: BoxFit.contain,
    ),
    SvgPicture.asset(
      ScheduleAssets.t20BlastLogo,
      width: 62 * _scale,
      height: 36 * _scale,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 124.22 * _scale,
      height: 51.33 * _scale,
      child: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: slides.length,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemBuilder: (context, index) {
              return SizedBox.expand(
                child: Align(
                  alignment: const Alignment(-0.55, -0.45),
                  child: slides[index],
                ),
              );
            },
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 8 * _scale,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(slides.length, (index) {
                final isActive = _currentIndex == index;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  margin: EdgeInsets.symmetric(horizontal: 2.5 * _scale),
                  width: isActive ? 13 * _scale : 5 * _scale,
                  height: 5 * _scale,
                  decoration: BoxDecoration(
                    color: isActive ? Colors.white : ArenaColors.accentBlue,
                    borderRadius: BorderRadius.circular(20),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
