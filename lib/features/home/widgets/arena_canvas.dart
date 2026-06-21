import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';
import '../../../shared/league_strip.dart';
import '../../../shared/section_button.dart';
import 'arena_background.dart';
import 'arena_header.dart';
import 'live_pill.dart';
import 'match_hero.dart';
import 'score_action_row.dart';
import 'feature_grid.dart';
import 'story_card.dart';
import 'video_reward_card.dart';

class ArenaCanvas extends StatelessWidget {
  const ArenaCanvas({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: const [
        Positioned.fill(child: ColoredBox(color: ArenaColors.pageTail)),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 1627,
          child: ArenaBackground(),
        ),
        Positioned(
          top: 1,
          left: 0,
          width: 373,
          height: 60,
          child: ArenaHeader(),
        ),
        Positioned(top: 176.98, left: 24, child: LivePill()),
        Positioned(
          top: 221.13,
          left: 24,
          width: 146.58,
          height: 60.57,
          child: LeagueStrip(),
        ),
        Positioned(top: 291.96, left: 24, right: 24, child: MatchHero()),
        Positioned(top: 370, left: 24, width: 327, child: ScoreActionRow()),
        Positioned(top: 469, left: 24, width: 327, child: FeatureGrid()),
        Positioned(
          top: 745,
          left: 24,
          width: 327,
          child: SectionButton(label: 'SOCIALS'),
        ),
        Positioned(top: 839, left: 24, width: 327, child: StoryCardRow()),
        Positioned(
          top: 1072,
          left: 24,
          width: 327,
          child: SectionButton(label: 'REWARDS'),
        ),
        Positioned(
          top: 1149,
          left: 24,
          width: 327,
          height: 417,
          child: VideoRewardCard(),
        ),
      ],
    );
  }
}
