import 'package:flutter/material.dart';

/// Date badge with gradient border used on match cards.
class DateGradientChip extends StatelessWidget {
  const DateGradientChip({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    const double borderWidth = 1.2;

    return Container(
      padding: const EdgeInsets.all(borderWidth),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(100)),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFF35245F),
            Color(0xFF4A63D9),
            Color(0xFF4FD8FF),
          ],
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: const BoxDecoration(
          color: Color(0xFF21174A),
          borderRadius: BorderRadius.all(Radius.circular(100)),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
