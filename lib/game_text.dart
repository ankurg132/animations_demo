import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GameText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;
  final Color outlineColor;

  const GameText({
    super.key,
    required this.text,
    this.fontSize = 40,
    this.color = Colors.white,
    this.outlineColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Outline/Shadow
        Text(
          text,
          style: GoogleFonts.luckiestGuy(
            fontSize: fontSize,
            fontWeight: FontWeight.w900,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 6
              ..color = outlineColor,
          ),
        ),
        // Main Text
        Text(
          text,
          style: GoogleFonts.luckiestGuy(
            fontSize: fontSize,
            fontWeight: FontWeight.w900,
            color: color,
            shadows: [
              Shadow(
                offset: const Offset(0, 4),
                blurRadius: 0,
                color: Colors.black.withOpacity(0.5),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
