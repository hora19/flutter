import 'package:flutter/material.dart';
import 'dart:math';

class TopPlayersPage extends StatelessWidget {
  const TopPlayersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const CrystalRainbowBackground(),
    );
  }
}

// ------------------- CRYSTAL RAINBOW BACKGROUND -------------------
class CrystalRainbowBackground extends StatefulWidget {
  const CrystalRainbowBackground({super.key});

  @override
  State<CrystalRainbowBackground> createState() =>
      _CrystalRainbowBackgroundState();
}

class _CrystalRainbowBackgroundState extends State<CrystalRainbowBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: -100, end: 100).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const _BaseCrystalBackground(),
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return CustomPaint(
              painter: _RainbowCrystalPainter(offset: _animation.value),
              size: MediaQuery.of(context).size,
            );
          },
        ),
        const _ParticleOverlay(),
      ],
    );
  }
}

// ------------------- BASE DARK METALLIC BACKGROUND -------------------
class _BaseCrystalBackground extends StatelessWidget {
  const _BaseCrystalBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0A1A3A),
            Color(0xFF123D6A),
            Color(0xFF0A244A),
          ],
        ),
      ),
    );
  }
}

// ------------------- RAINBOW CRYSTAL SHIMMER -------------------
class _RainbowCrystalPainter extends CustomPainter {
  final double offset;
  _RainbowCrystalPainter({required this.offset});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: const [
          Colors.red,
          Colors.orange,
          Colors.yellow,
          Colors.green,
          Colors.blue,
          Colors.indigo,
          Colors.purple,
        ],
        stops: [0, 0.15, 0.3, 0.45, 0.6, 0.75, 1],
        tileMode: TileMode.mirror,
      ).createShader(Rect.fromLTWH(offset, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant _RainbowCrystalPainter oldDelegate) => true;
}

// ------------------- FLOATING PARTICLES -------------------
class _ParticleOverlay extends StatelessWidget {
  const _ParticleOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ParticlePainter(),
      size: MediaQuery.of(context).size,
    );
  }
}

class _ParticlePainter extends CustomPainter {
  final Random _random = Random();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.08);

    for (int i = 0; i < 80; i++) {
      final x = _random.nextDouble() * size.width;
      final y = _random.nextDouble() * size.height;
      final radius = _random.nextDouble() * 3 + 1;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) => true;
}
