import 'package:flutter/material.dart';

import '../../../core/arena_assets.dart';
import '../../../core/arena_colors.dart';

class StoryCardRow extends StatelessWidget {
  const StoryCardRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        StoryCard(
          image: ArenaAssets.storyDavid,
          title: 'David Warner',
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
        SizedBox(width: 10.72),
        StoryCard(
          image: ArenaAssets.storyPant,
          title: 'Rishabh Pant',
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ],
    );
  }
}

class StoryCard extends StatelessWidget {
  const StoryCard({
    required this.image,
    required this.title,
    required this.fit,
    required this.alignment,
    super.key,
  });

  final String image;
  final String title;
  final BoxFit fit;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    const double radius = 16.01;
    return Container(
      width: 158.14,
      height: 209.18,
      padding: const EdgeInsets.all(1),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(radius)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF151621), Color(0xFF52B4F5)],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(image, fit: fit, alignment: alignment),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xE6000000)],
                  stops: [0.28, 0.82],
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 23.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TATA IPL 2026',
                    style: TextStyle(
                      color: ArenaColors.purple,
                      fontFamily: 'Manrope',
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      height: 1.5,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'Manrope',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      height: 1.13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
