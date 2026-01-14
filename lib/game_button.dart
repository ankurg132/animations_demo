import 'package:flutter/material.dart';

class GameButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String text;
  final Color color;
  final Color shadowColor;
  final double width;
  final double height;
  final double depth;

  const GameButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.color = Colors.green, // Nice game blue
    this.shadowColor = const Color(0xFF4A89DC), // Darker blue
    this.width = 200,
    this.height = 60,
    this.depth = 6,
  });

  @override
  State<GameButton> createState() => _GameButtonState();
}

class _GameButtonState extends State<GameButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onPressed,
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Shadow / Base Layer
            Positioned(
              bottom: 0,
              child: Container(
                width: widget.width,
                height: widget.height - (widget.depth / 2),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            // 3D Depth Layer
            Positioned(
              bottom: 2, // Slight lift from shadow
              child: Container(
                width: widget.width,
                height: widget.height - 4,
                decoration: BoxDecoration(
                  color: widget.shadowColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.black54, width: 1),
                ),
              ),
            ),
            // Top Face Layer (Animated)
            AnimatedPositioned(
              duration: const Duration(milliseconds: 50),
              bottom: _isPressed ? 2 : widget.depth + 2,
              child: Container(
                width: widget.width,
                height: widget.height - widget.depth - 4,
                decoration: BoxDecoration(
                  color: widget.color,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.black87, width: 1.5),
                ),
                alignment: Alignment.center,
                child: Text(
                  widget.text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
