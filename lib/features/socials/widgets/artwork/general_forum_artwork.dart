import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'match_threads_artwork.dart';

class GeneralForumArtwork extends StatelessWidget {
  const GeneralForumArtwork({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        Positioned(
          left: 27,
          top: -5.67,
          child: RotatedChatBubbleRow(angle: 25.84, reversed: false),
        ),
        Positioned(
          left: 52.44,
          top: -30.79,
          child: RotatedChatBubbleRow(angle: 25.84, reversed: true),
        ),
        Positioned(
          left: -3.93,
          top: 53.26,
          child: RotatedChatBubbleRow(angle: 27.83, reversed: false),
        ),
        Positioned(
          left: 22.37,
          top: 29.04,
          child: RotatedChatBubbleRow(angle: 27.83, reversed: true),
        ),
      ],
    );
  }
}

class RotatedChatBubbleRow extends StatelessWidget {
  const RotatedChatBubbleRow({
    required this.angle,
    required this.reversed,
    super.key,
  });

  final double angle;
  final bool reversed;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle * math.pi / 180,
      child: ChatBubbleRow(reversed: reversed),
    );
  }
}
