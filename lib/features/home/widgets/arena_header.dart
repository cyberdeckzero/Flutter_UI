import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/arena_assets.dart';
import '../../../core/arena_colors.dart';

class ArenaHeader extends StatelessWidget {
  const ArenaHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24.2, top: 14, right: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(ArenaAssets.logoMark, width: 30.2, height: 29.3),
          const SizedBox(width: 6.3),
          const Padding(
            padding: EdgeInsets.only(top: 2.7),
            child: Text(
              'ARENA',
              style: TextStyle(
                color: ArenaColors.textPrimary,
                fontFamily: 'BebasNeue',
                fontSize: 22.88,
                height: 1,
                letterSpacing: 0,
              ),
            ),
          ),
          const Spacer(),
          SvgPicture.asset(ArenaAssets.bellButton, width: 31.33, height: 31.33),
          const SizedBox(width: 9.8),
          SvgPicture.asset(ArenaAssets.chatButton, width: 31.33, height: 31.33),
        ],
      ),
    );
  }
}
