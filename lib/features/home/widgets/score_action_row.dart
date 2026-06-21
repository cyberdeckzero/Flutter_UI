import 'package:flutter/material.dart';

import 'gods_eye_button.dart';
import 'match_score.dart';

class ScoreActionRow extends StatelessWidget {
  const ScoreActionRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: GodsEyeButton()),
        SizedBox(width: 20.5),
        MatchScore(),
      ],
    );
  }
}
