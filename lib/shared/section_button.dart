import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/arena_assets.dart';
import '../core/arena_colors.dart';

/// Gradient-bordered section button used across all three screens
/// (e.g. "SOCIALS", "REWARDS", "Share").
class SectionButton extends StatelessWidget {
  const SectionButton({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52.36,
      alignment: Alignment.center,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0x66FFFFFF), Color(0x00FFFFFF), Color(0x66FFFFFF)],
            stops: [0, 0.74, 1],
          ),
          borderRadius: BorderRadius.all(Radius.circular(16.43)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(0.51),
          child: DecoratedBox(
            decoration: const BoxDecoration(
              color: ArenaColors.buttonViolet,
              borderRadius: BorderRadius.all(Radius.circular(15.92)),
            ),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'BebasNeue',
                      fontSize: 20,
                      height: 1,
                      letterSpacing: 0.51,
                    ),
                  ),
                  const SizedBox(width: 7),
                  SvgPicture.string(
                    ArenaAssets.sectionArrowSvg,
                    width: 9.932,
                    height: 8.213,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
