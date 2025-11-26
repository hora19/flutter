import 'dart:math';
import 'package:flutter/material.dart';

class TopPlayersPage extends StatefulWidget {
  const TopPlayersPage({super.key});

  @override
  State<TopPlayersPage> createState() => _TopPlayersPageState();
}

class _TopPlayersPageState extends State<TopPlayersPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController =
        AnimationController(vsync: this, duration: const Duration(seconds: 4))
          ..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // FIFA style dark purple background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1A1A2E), Color(0xFF3C1053)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // Broken glass overlay
          CustomPaint(
            size: MediaQuery.of(context).size,
            painter: BrokenGlassPainter(),
          ),
          // Continuous wave animation
          AnimatedBuilder(
            animation: _waveController,
            builder: (context, child) {
              return CustomPaint(
                size: MediaQuery.of(context).size,
                painter: WavePainter(_waveController.value),
              );
            },
          ),
          // Top Players content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    "Top Players",
                    style: TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return Card(
                          color: Colors.deepPurple.withOpacity(0.7),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.purpleAccent,
                              child: Text("${index + 1}"),
                            ),
                            title: Text(
                              "Player ${index + 1}",
                              style: const TextStyle(color: Colors.white),
                            ),
                            subtitle: const Text(
                              "Rating: ★★★★★",
                              style: TextStyle(color: Colors.white70),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

// Broken Glass Painter
class BrokenGlassPainter extends CustomPainter {
  final Random _random = Random();

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.purpleAccent.withOpacity(0.3);

    for (int i = 0; i < 40; i++) {
      double x = _random.nextDouble() * size.width;
      double y = _random.nextDouble() * size.height;
      double w = 10 + _random.nextDouble() * 30;
      double h = 10 + _random.nextDouble() * 30;

      Path path = Path();
      path.moveTo(x, y);
      path.lineTo(x + w * _random.nextDouble(), y + h * _random.nextDouble());
      path.lineTo(x + w * _random.nextDouble(), y + h * _random.nextDouble());
      path.close();

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Wave Painter
class WavePainter extends CustomPainter {
  final double animationValue;

  WavePainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    Paint wavePaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.purpleAccent, Colors.deepPurple],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    Path path = Path();
    double yOffset = size.height * 0.7;
    path.moveTo(0, yOffset);

    for (double x = 0; x <= size.width; x++) {
      double y = 20 *
              sin((x / size.width * 2 * pi) + (animationValue * 2 * pi)) +
          yOffset;
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, wavePaint);
  }

  @override
  bool shouldRepaint(covariant WavePainter oldDelegate) => true;
}
