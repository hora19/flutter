import 'package:flutter/material.dart';

// ------------------------------------------------------------------
// WIDGET 1: AnimatedGradientText (SEAMLESS)
// ------------------------------------------------------------------
class AnimatedGradientText extends StatefulWidget {
  const AnimatedGradientText(
    this.text, {
    required this.gradient,
    this.style,
    this.animationDuration = const Duration(seconds: 4),
    super.key,
  });

  final String text;
  final TextStyle? style;
  final Gradient gradient;
  final Duration animationDuration;

  @override
  State<AnimatedGradientText> createState() => _AnimatedGradientTextState();
}

class _AnimatedGradientTextState extends State<AnimatedGradientText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: widget.animationDuration)
          ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final offset =
            Tween<double>(begin: -4.0, end: 4.0).animate(_controller).value;

        return ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) {
            return LinearGradient(
              colors: widget.gradient.colors,
              begin: Alignment(offset, 0),
              end: Alignment(offset + 1, 0),
            ).createShader(bounds);
          },
          child: Text(widget.text, style: widget.style),
        );
      },
    );
  }
}

// ------------------------------------------------------------------
// WIDGET 2: StaticDarkCard
// ------------------------------------------------------------------
class StaticDarkCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const StaticDarkCard({
    required this.child,
    this.padding = const EdgeInsets.all(18),
    super.key,
  });

  final Color softPinkColor = const Color.fromARGB(255, 93, 78, 81);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: softPinkColor,
        borderRadius: BorderRadius.circular(10.0),
        boxShadow: const [
          BoxShadow(
            color: Color.fromARGB(50, 0, 0, 0),
            blurRadius: 10,
            offset: Offset(0, 5),
          )
        ],
      ),
      child: Padding(
        padding: padding,
        child: child,
      ),
    );
  }
}

// ------------------------------------------------------------------
// WIDGET 3: Gradient Button Style Helper
// ------------------------------------------------------------------
ButtonStyle getAnimatedJoinButtonStyle({
  required Gradient gradient,
  required Color textColor,
  double radius = 10.0,
}) {
  return ElevatedButton.styleFrom(
    backgroundColor: Colors.transparent,
    shadowColor: Colors.transparent,
    padding: EdgeInsets.zero,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    ),
  );
}

// ------------------------------------------------------------------
// ⭐ WIDGET 4: SHINY FIFA CARD (FULL READY)
// ------------------------------------------------------------------
class ShinyFifaCard extends StatefulWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const ShinyFifaCard({
    super.key,
    required this.child,
    this.borderRadius = 14,
    this.padding = const EdgeInsets.all(18),
  });

  @override
  State<ShinyFifaCard> createState() => _ShinyFifaCardState();
}

class _ShinyFifaCardState extends State<ShinyFifaCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _shineController;

  @override
  void initState() {
    super.initState();
    _shineController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _shineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shineController,
      builder: (context, child) {
        final slide = _shineController.value * 2 - 1;

        return Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF3A2C4E),
                Color(0xFF4B3B60),
                Color(0xFF2A203A),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color.fromARGB(150, 0, 0, 0),
                blurRadius: 12,
                offset: Offset(0, 6),
              )
            ],
          ),
          child: Stack(
            children: [
              Padding(
                padding: widget.padding,
                child: widget.child,
              ),

              // ⭐ MOVING SHINE LAYER
              Opacity(
                opacity: 0.45,
                child: Transform.translate(
                  offset: Offset(slide * 250, 0),
                  child: Transform.rotate(
                    angle: -0.5,
                    child: Container(
                      width: 90,
                      height: 250,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withOpacity(0.0),
                            Colors.white.withOpacity(0.8),
                            Colors.white.withOpacity(0.0),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
