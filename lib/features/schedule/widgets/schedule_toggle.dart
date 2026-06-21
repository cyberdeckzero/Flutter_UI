import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';

/// Results / Fixtures segmented toggle used on the Schedule screen.
class ScheduleToggle extends StatefulWidget {
  const ScheduleToggle({super.key});

  @override
  State<ScheduleToggle> createState() => _ScheduleToggleState();
}

class _ScheduleToggleState extends State<ScheduleToggle> {
  bool _showFixtures = true;

  @override
  Widget build(BuildContext context) {
    const double width = 327;
    const double height = 35;
    const double outerRadius = 20;
    const double innerGap = 3;

    return GestureDetector(
      onTap: () => setState(() => _showFixtures = !_showFixtures),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: ArenaColors.toggleBg,
          border: Border.all(color: ArenaColors.toggleBorder),
          borderRadius: BorderRadius.circular(outerRadius),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1F000000),
              offset: Offset(0, 1),
              blurRadius: 4,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(outerRadius),
          child: Stack(
            children: [
              // Active pill
              Padding(
                padding: const EdgeInsets.all(innerGap),
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  alignment: _showFixtures
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: 0.5,
                    heightFactor: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: ArenaColors.deepViolet,
                        border: Border.all(color: const Color(0x0D52B4F5)),
                        borderRadius: BorderRadius.circular(outerRadius),
                      ),
                    ),
                  ),
                ),
              ),
              // Labels
              Positioned.fill(
                child: Row(
                  children: [
                    Expanded(
                      child: Center(
                        child: Text(
                          'Results',
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: _showFixtures
                                ? const Color(0xFFC7C7C7)
                                : Colors.white,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          'Fixtures',
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: _showFixtures
                                ? Colors.white
                                : const Color(0xFFC7C7C7),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
