import 'package:flutter/material.dart';
import 'dart:math';
import 'load_points_page.dart';

class PointsAddButton extends StatefulWidget {
  final int points;
  final Function(int) onPointsAdded;

  const PointsAddButton({
    super.key,
    required this.points,
    required this.onPointsAdded,
  });

  @override
  State<PointsAddButton> createState() => _PointsAddButtonState();
}

class _PointsAddButtonState extends State<PointsAddButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Alignment> beginAlignment;
  late Animation<Alignment> endAlignment;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4), // slower for smooth wave
    )..repeat();

    // Animate gradient begin and end positions for smooth flow
    beginAlignment = Tween<Alignment>(
      begin: const Alignment(-1.0, 0),
      end: const Alignment(1.0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    endAlignment = Tween<Alignment>(
      begin: const Alignment(0.0, 0),
      end: const Alignment(2.0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Generate a subtle shimmer effect using sine wave
  double getShimmerOffset() {
    return sin(_controller.value * 2 * pi) * 0.1; // range -0.1 → 0.1
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final shimmerOffset = getShimmerOffset();

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.amber.withOpacity(0.4),
                blurRadius: 12,
                spreadRadius: 1,
              ),
            ],
            gradient: LinearGradient(
              begin: Alignment(
                  beginAlignment.value.x + shimmerOffset, 0), // dynamic shimmer
              end: Alignment(endAlignment.value.x + shimmerOffset, 0),
              colors: const [
                Color(0xFF1A1A1A),
                Color(0xFF4A3A00),
                Color(0xFFFFD700), // bright gold shine
                Color(0xFF4A3A00),
                Color(0xFF1A1A1A),
              ],
              tileMode: TileMode.mirror,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: const [
                    Color(0xFFFFD700),
                    Colors.white,
                    Color(0xFFFFA800),
                  ],
                  begin: Alignment(-1 + shimmerOffset, -1),
                  end: Alignment(1 + shimmerOffset, 1),
                  tileMode: TileMode.mirror,
                ).createShader(bounds),
                child: Text(
                  "${widget.points} Points",
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () async {
                  final added = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoadPointsPage()),
                  );

                  if (added != null && added is int) {
                    widget.onPointsAdded(added);
                  }
                },
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.amber.withOpacity(0.8),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      "+",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFFFFA800),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
