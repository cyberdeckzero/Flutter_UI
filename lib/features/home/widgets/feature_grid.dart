import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';
import 'feature_tile.dart';

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({super.key});

  static const _featureStart = Color(0xFF15133A);

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 13,
      runSpacing: 10,
      children: [
        FeatureTile(
          title: 'SCHEDULE',
          variant: FeatureVariant.schedule,
          colors: [_featureStart, ArenaColors.accentBlue],
          strokeColor: ArenaColors.accentBlue,
        ),
        FeatureTile(
          title: 'TABLE',
          variant: FeatureVariant.table,
          colors: [_featureStart, ArenaColors.purple],
          strokeColor: ArenaColors.purple,
        ),
        FeatureTile(
          title: 'ARENA\nMETRICS',
          variant: FeatureVariant.metrics,
          colors: [_featureStart, ArenaColors.purple],
          strokeColor: ArenaColors.purple,
        ),
        FeatureTile(
          title: 'LEADERBOARD',
          variant: FeatureVariant.leaderboard,
          colors: [_featureStart, ArenaColors.accentBlue],
          strokeColor: ArenaColors.accentBlue,
        ),
      ],
    );
  }
}
