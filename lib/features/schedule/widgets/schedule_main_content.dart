import 'package:flutter/material.dart';

import 'schedule_toggle.dart';
import 'match_card.dart';

class ScheduleMainContent extends StatelessWidget {
  const ScheduleMainContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.only(top: 36, left: 24, right: 24),
      child: Column(
        children: [
          ScheduleToggle(),
          SizedBox(height: 20),
          MatchCard(
            matchNumber: '67th Match',
            team1: 'SRH',
            team2: 'RCB',
            badge: 'Live',
            badgeColor: Color(0x1AE63946),
            badgeBorder: Color(0xFF892C33),
            venue: 'Narendra Modi Stadium',
          ),
          SizedBox(height: 10),
          MatchCard(
            matchNumber: '68th Match',
            team1: 'SRH',
            team2: 'RCB',
            badge: 'MAY, THU 22',
            badgeColor: Colors.transparent,
            badgeBorder: Colors.transparent,
            venue: 'Narendra Modi Stadium',
            isDateChip: true,
          ),
          SizedBox(height: 10),
          MatchCard(
            matchNumber: '69th Match',
            team1: 'SRH',
            team2: 'RCB',
            badge: 'MAY, THU 22',
            badgeColor: Colors.transparent,
            badgeBorder: Colors.transparent,
            venue: 'Narendra Modi Stadium',
            isDateChip: true,
          ),
          SizedBox(height: 10),
          MatchCard(
            matchNumber: '70th Match',
            team1: 'SRH',
            team2: 'RCB',
            badge: 'MAY, THU 22',
            badgeColor: Colors.transparent,
            badgeBorder: Colors.transparent,
            venue: 'Narendra Modi Stadium',
            isDateChip: true,
          ),
        ],
      ),
    );
  }
}
