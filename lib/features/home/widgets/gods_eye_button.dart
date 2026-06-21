import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';

class GodsEyeButton extends StatelessWidget {
  const GodsEyeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.9,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ArenaColors.textPrimary,
          border: Border.all(color: const Color(0xFFE7F3FF), width: 0.5),
          borderRadius: BorderRadius.circular(16.43),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A52B4F5),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: const Stack(
          alignment: Alignment.center,
          children: [
            Text(
              "GOD’S EYE VIEW",
              style: TextStyle(
                color: Colors.black,
                fontFamily: 'BebasNeue',
                fontSize: 20,
                height: 1,
              ),
            ),
            Opacity(opacity: 0, child: Text("GOD'S EYE VIEW")),
          ],
        ),
      ),
    );
  }
}
