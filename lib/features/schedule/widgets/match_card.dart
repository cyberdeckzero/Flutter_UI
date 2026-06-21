import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../core/arena_assets.dart';
import '../../../core/arena_colors.dart';
import 'date_gradient_chip.dart';

class MatchCard extends StatelessWidget {
  const MatchCard({
    required this.matchNumber,
    required this.team1,
    required this.team2,
    required this.badge,
    required this.badgeColor,
    required this.badgeBorder,
    required this.venue,
    this.isDateChip = false,
    super.key,
  });

  final String matchNumber;
  final String team1;
  final String team2;
  final String badge;
  final Color badgeColor;
  final Color badgeBorder;
  final String venue;
  final bool isDateChip;

  @override
  Widget build(BuildContext context) {
    const radius = 10.0;

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 28, sigmaY: 28),
        child: Container(
          padding: const EdgeInsets.all(1),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(radius)),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                ArenaColors.matchCardBorderTop,
                ArenaColors.accentBlue,
              ],
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: ArenaColors.matchCardBg,
              borderRadius: BorderRadius.circular(radius - 1),
            ),
            child: Column(
              children: [
                // Header — "XXth Match" with gradient divider
                Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      child: Center(
                        child: Text(
                          matchNumber,
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFFCCCCCC),
                            height: 1,
                          ),
                        ),
                      ),
                    ),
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
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            ScheduleAssets.teamSrh,
                            width: 37,
                            height: 40,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            team1,
                            style: const TextStyle(
                              fontFamily: 'BebasNeue',
                              fontSize: 24,
                              height: 1,
                              letterSpacing: 1,
                              color: ArenaColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      isDateChip
                          ? DateGradientChip(text: badge)
                          : Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: badgeColor,
                                border: Border.all(color: badgeBorder),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Text(
                                badge,
                                style: const TextStyle(
                                  fontFamily: 'PlusJakartaSans',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                  height: 1,
                                ),
                              ),
                            ),
                      Row(
                        children: [
                          Text(
                            team2,
                            style: const TextStyle(
                              fontFamily: 'BebasNeue',
                              fontSize: 24,
                              height: 1,
                              letterSpacing: 1,
                              color: ArenaColors.textPrimary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Opacity(
                            opacity: 0.8,
                            child: Image.asset(
                              ScheduleAssets.teamRcb,
                              width: 40,
                              height: 40,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.stadium_outlined,
                      color: Color(0xFF52B4F5),
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      venue,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: ArenaColors.textPrimary,
                        height: 2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
