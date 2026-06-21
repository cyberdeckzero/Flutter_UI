import 'package:flutter/material.dart';

/// Reusable gradient-filled text using a ShaderMask.
class GradientText extends StatelessWidget {
  const GradientText(
    this.text, {
    required this.style,
    required this.gradient,
    super.key,
  });

  final String text;
  final TextStyle style;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) =>
          gradient.createShader(Offset.zero & bounds.size),
      child: Text(text, maxLines: 1, style: style),
    );
  }
}
