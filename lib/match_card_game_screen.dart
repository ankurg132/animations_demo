import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MatchCardGameScreen extends StatelessWidget {
  const MatchCardGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFE74C3C,
      ), // Different bg color for distinction
      appBar: AppBar(
        title: Hero(
          tag: 'game_title_match_card',
          child: Material(
            color: Colors.transparent,
            child: Text(
              "Match the Card",
              style: GoogleFonts.luckiestGuy()..copyWith(fontSize: 28),
            ),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Text(
          "Card Game Area",
          style: GoogleFonts.luckiestGuy(fontSize: 40, color: Colors.white),
        ),
      ),
    );
  }
}
