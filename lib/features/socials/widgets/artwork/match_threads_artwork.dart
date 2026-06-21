import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class MatchThreadsArtwork extends StatelessWidget {
  const MatchThreadsArtwork({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        Positioned(
          left: 28.94,
          top: 13,
          child: ChatBubbleRow(reversed: true),
        ),
        Positioned(
          left: 17,
          top: 46.7,
          child: ChatBubbleRow(reversed: false),
        ),
      ],
    );
  }
}

class ChatBubbleRow extends StatelessWidget {
  const ChatBubbleRow({required this.reversed, super.key});

  final bool reversed;

  @override
  Widget build(BuildContext context) {
    final avatar = ChatAvatar(
      asset: reversed ? SocialsAssets2.chatAvatar2 : SocialsAssets2.chatAvatar1,
    );
    final bubble = ChatBubble(reversed: reversed);

    return ImageFiltered(
      imageFilter: ui.ImageFilter.blur(sigmaX: 0.816, sigmaY: 0.816),
      child: Opacity(
        opacity: 0.72,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: reversed
              ? [bubble, const SizedBox(width: 3.264), avatar]
              : [avatar, const SizedBox(width: 3.264), bubble],
        ),
      ),
    );
  }
}

class ChatAvatar extends StatelessWidget {
  const ChatAvatar({required this.asset, super.key});

  final String asset;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Image.asset(
        asset,
        width: 13.056,
        height: 13.056,
        fit: BoxFit.cover,
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  const ChatBubble({required this.reversed, super.key});

  final bool reversed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 102.816,
      height: 27.336,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: reversed ? const Color(0xFF2C0688) : const Color(0xFF242424),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 0.408,
        ),
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(6.528),
          topRight: const Radius.circular(6.528),
          bottomLeft: Radius.circular(reversed ? 6.528 : 2.448),
          bottomRight: Radius.circular(reversed ? 2.448 : 6.528),
        ),
      ),
      child: Text(
        reversed
            ? 'i got to say these are some\nintense matches'
            : 'We gotta give the RR fans some\nsympathy now',
        maxLines: 2,
        textAlign: reversed ? TextAlign.right : TextAlign.left,
        style: const TextStyle(
          color: Colors.white,
          fontFamily: 'Manrope',
          fontSize: 5.712,
          height: 1.62,
        ),
      ),
    );
  }
}

// Re-export asset references used by socials artwork widgets.
class SocialsAssets2 {
  const SocialsAssets2._();
  static const chatAvatar1 = 'assets/arena/socials/cards/chat_avatar_1.png';
  static const chatAvatar2 = 'assets/arena/socials/cards/chat_avatar_2.png';
}
