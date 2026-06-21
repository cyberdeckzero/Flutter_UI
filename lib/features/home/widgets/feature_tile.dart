import 'package:flutter/material.dart';

import '../../../core/arena_assets.dart';
import '../../../shared/frosted_arrow_button.dart';
import '../painters/feature_union_painter.dart';

enum FeatureVariant { schedule, table, metrics, leaderboard }

class FeatureUnionOverlay extends StatelessWidget {
  const FeatureUnionOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: const FeatureUnionPainter());
  }
}

class _FeatureArtworkData {
  const _FeatureArtworkData({
    required this.asset,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
  });

  static _FeatureArtworkData fromVariant(FeatureVariant variant) {
    return switch (variant) {
      FeatureVariant.schedule => const _FeatureArtworkData(
        asset: ArenaAssets.scheduleArt,
        left: 78,
        top: 13,
        width: 78,
        height: 94,
      ),
      FeatureVariant.table => const _FeatureArtworkData(
        asset: ArenaAssets.tableArt,
        left: 78.22,
        top: 9.29,
        width: 79,
        height: 107,
      ),
      FeatureVariant.metrics => const _FeatureArtworkData(
        asset: ArenaAssets.arenaMetricsArt,
        left: 83.77,
        top: 3.58,
        width: 73,
        height: 111,
      ),
      FeatureVariant.leaderboard => const _FeatureArtworkData(
        asset: ArenaAssets.leaderboardArt,
        left: 93.62,
        top: 11.03,
        width: 64,
        height: 101,
      ),
    };
  }

  final String asset;
  final double left;
  final double top;
  final double width;
  final double height;
}

class FeatureTile extends StatelessWidget {
  const FeatureTile({
    required this.title,
    required this.variant,
    required this.colors,
    required this.strokeColor,
    super.key,
  });

  final String title;
  final FeatureVariant variant;
  final List<Color> colors;
  final Color strokeColor;

  @override
  Widget build(BuildContext context) {
    final artwork = _FeatureArtworkData.fromVariant(variant);

    return SizedBox(
      width: 157,
      height: 120,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, strokeColor],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: colors,
                ),
              ),
              child: Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  const Positioned(
                    left: -21,
                    top: 0.22,
                    width: 197,
                    height: 117.55,
                    child: FeatureUnionOverlay(),
                  ),
                  Positioned(
                    left: artwork.left,
                    top: artwork.top,
                    width: artwork.width,
                    height: artwork.height,
                    child: Image.asset(artwork.asset, fit: BoxFit.fill),
                  ),
                  Positioned(
                    left: 15,
                    top: 19,
                    right: 8,
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'BebasNeue',
                        fontSize: 20,
                        height: 1,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 15,
                    top: 81,
                    child: FrostedArrowButton(),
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
