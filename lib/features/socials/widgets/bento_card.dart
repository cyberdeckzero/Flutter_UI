import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';
import '../painters/diagonal_stripe_painter.dart';
import 'artwork/match_threads_artwork.dart';
import 'artwork/general_forum_artwork.dart';
import 'artwork/metrics_artwork.dart';
import 'artwork/ask_me_artwork.dart';
import 'artwork/trivia_artwork.dart';
import 'artwork/facts_artwork.dart';

enum BentoVariant {
  matchThreads,
  generalForum,
  metrics,
  askMeAnything,
  trivia,
  facts,
}

class _BentoVariantData {
  const _BentoVariantData({
    required this.label,
    required this.blue,
    required this.centered,
  });

  final String label;
  final bool blue;
  final bool centered;

  static const values = {
    BentoVariant.matchThreads: _BentoVariantData(
      label: 'Match Threads',
      blue: true,
      centered: false,
    ),
    BentoVariant.generalForum: _BentoVariantData(
      label: 'General Forum',
      blue: false,
      centered: true,
    ),
    BentoVariant.metrics: _BentoVariantData(
      label: 'Metrics',
      blue: false,
      centered: false,
    ),
    BentoVariant.askMeAnything: _BentoVariantData(
      label: 'Ask me anything',
      blue: true,
      centered: true,
    ),
    BentoVariant.trivia: _BentoVariantData(
      label: 'Trivia',
      blue: true,
      centered: false,
    ),
    BentoVariant.facts: _BentoVariantData(
      label: 'Facts',
      blue: false,
      centered: true,
    ),
  };

  factory _BentoVariantData.of(BentoVariant variant) => values[variant]!;
}

class BentoCard extends StatelessWidget {
  const BentoCard({required this.variant, super.key});

  final BentoVariant variant;

  @override
  Widget build(BuildContext context) {
    final data = _BentoVariantData.of(variant);

    return SizedBox(
      width: 158,
      height: 121,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: data.blue ? _blueBorderGradient : _purpleBorderGradient,
        ),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(11),
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                const Positioned.fill(child: ColoredBox(color: Colors.black)),
                Positioned.fill(child: _CardGradient(blue: data.blue)),
                Positioned.fill(child: _CardArtwork(variant: variant)),
                const Positioned.fill(
                  child: CustomPaint(painter: DiagonalStripePainter()),
                ),
                const Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 78,
                  child: _BottomFade(),
                ),
                Positioned(
                  left: data.centered ? 0 : 8,
                  right: data.centered ? 0 : 8,
                  top: 91,
                  child: Text(
                    data.label,
                    maxLines: 1,
                    textAlign:
                        data.centered ? TextAlign.center : TextAlign.left,
                    style: const TextStyle(
                      color: ArenaColors.textPrimary,
                      fontFamily: 'BebasNeue',
                      fontSize: 20,
                      height: 1,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static const _blueBorderGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      ArenaColors.accentBlue,
      Colors.transparent,
      ArenaColors.accentBlue,
    ],
    stops: [0.02, 0.5, 0.8],
  );

  static const _purpleBorderGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [ArenaColors.purple, Colors.transparent],
    stops: [0, 1],
  );
}

class _CardGradient extends StatelessWidget {
  const _CardGradient({required this.blue});

  final bool blue;

  @override
  Widget build(BuildContext context) {
    if (!blue) {
      return const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [ArenaColors.purple, Color(0x00000000)],
            stops: [0, 1],
          ),
        ),
      );
    }

    return const Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [ArenaColors.accentBlue, Color(0x00000000)],
                stops: [0.02, 0.98],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [Color(0x00000000), ArenaColors.accentBlue],
                stops: [0.5, 0.8],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CardArtwork extends StatelessWidget {
  const _CardArtwork({required this.variant});

  final BentoVariant variant;

  @override
  Widget build(BuildContext context) {
    return switch (variant) {
      BentoVariant.matchThreads => const MatchThreadsArtwork(),
      BentoVariant.generalForum => const GeneralForumArtwork(),
      BentoVariant.metrics => const MetricsArtwork(),
      BentoVariant.askMeAnything => const AskMeArtwork(),
      BentoVariant.trivia => const TriviaArtwork(),
      BentoVariant.facts => const FactsArtwork(),
    };
  }
}

class _BottomFade extends StatelessWidget {
  const _BottomFade();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x00000000), Color(0xE6000000)],
        ),
      ),
    );
  }
}
