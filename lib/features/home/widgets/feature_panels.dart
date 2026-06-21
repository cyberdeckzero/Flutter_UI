import 'package:flutter/material.dart';

import '../painters/schedule_panel_painter.dart';
import '../painters/table_panel_painter.dart';
import '../painters/metrics_panel_painter.dart';
import '../painters/leaderboard_panel_painter.dart';

/// Glass panel wrapper used by all miniature panel widgets.
class FeatureGlassPanel extends StatelessWidget {
  const FeatureGlassPanel({
    required this.painter,
    this.padding = const EdgeInsets.all(4),
    this.opacity = 0.58,
    super.key,
  });

  final CustomPainter painter;
  final EdgeInsets padding;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Color.fromRGBO(17, 17, 21, opacity),
        borderRadius: BorderRadius.circular(3.5),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
          width: 0.3,
        ),
      ),
      child: Padding(
        padding: padding,
        child: CustomPaint(painter: painter),
      ),
    );
  }
}

class SchedulePanel extends StatelessWidget {
  const SchedulePanel({this.isBackPanel = false, super.key});

  final bool isBackPanel;

  @override
  Widget build(BuildContext context) {
    return FeatureGlassPanel(
      opacity: isBackPanel ? 0.6 : 0.54,
      padding: const EdgeInsets.all(3.85),
      painter: const SchedulePanelPainter(),
    );
  }
}

class TablePanel extends StatelessWidget {
  const TablePanel({this.isBackPanel = false, super.key});

  final bool isBackPanel;

  @override
  Widget build(BuildContext context) {
    return FeatureGlassPanel(
      opacity: isBackPanel ? 0.6 : 0.54,
      padding: const EdgeInsets.all(3.94),
      painter: const TablePanelPainter(),
    );
  }
}

class MetricsPanel extends StatelessWidget {
  const MetricsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureGlassPanel(
      opacity: 0.56,
      padding: EdgeInsets.all(5),
      painter: MetricsPanelPainter(),
    );
  }
}

class LeaderboardPanel extends StatelessWidget {
  const LeaderboardPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureGlassPanel(
      opacity: 0.58,
      padding: EdgeInsets.all(3),
      painter: LeaderboardPanelPainter(),
    );
  }
}
