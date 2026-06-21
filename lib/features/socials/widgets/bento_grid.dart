import 'package:flutter/material.dart';

import 'bento_card.dart';

class BentoGrid extends StatelessWidget {
  const BentoGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            BentoCard(variant: BentoVariant.matchThreads),
            SizedBox(width: 11),
            BentoCard(variant: BentoVariant.generalForum),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            BentoCard(variant: BentoVariant.metrics),
            SizedBox(width: 11),
            BentoCard(variant: BentoVariant.askMeAnything),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            BentoCard(variant: BentoVariant.trivia),
            SizedBox(width: 11),
            BentoCard(variant: BentoVariant.facts),
          ],
        ),
      ],
    );
  }
}
