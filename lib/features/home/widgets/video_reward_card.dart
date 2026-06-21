import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/arena_assets.dart';

class VideoRewardCard extends StatelessWidget {
  const VideoRewardCard({super.key});

  @override
  Widget build(BuildContext context) {
    const double r = 15.516;
    return Container(
      padding: const EdgeInsets.all(1),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(r)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF151621), Color(0xFF52B4F5)],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(r - 1),
        child: Stack(
          fit: StackFit.expand,
          children: [
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment(-0.4, -0.92),
                    end: Alignment(0.4, 0.92),
                    colors: [Color(0xFF15133A), Color(0xFF3934A0)],
                    stops: [0.017, 0.954],
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15.516),
                child: Image.asset(
                  ArenaAssets.rewardsBg,
                  fit: BoxFit.cover,
                  alignment: const Alignment(-0.065, 0),
                ),
              ),
            ),
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x00000000), Color(0x33000000), Colors.black],
                    stops: [0.0, 0.735, 1.0],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 29,
              bottom: 30,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'VIDEOS',
                    style: TextStyle(
                      fontFamily: 'BebasNeue',
                      fontSize: 20,
                      height: 29.09 / 20,
                      letterSpacing: 0.48,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  SvgPicture.asset(
                    ArenaAssets.rewardsArrow,
                    width: 11.3,
                    height: 9.7,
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
