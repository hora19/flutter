import 'package:flutter/material.dart';

class ViewPlayerProfilePage extends StatefulWidget {
  final String playerId;

  const ViewPlayerProfilePage({super.key, required this.playerId});

  @override
  State<ViewPlayerProfilePage> createState() => _ViewPlayerProfilePageState();
}

class _ViewPlayerProfilePageState extends State<ViewPlayerProfilePage>
    with TickerProviderStateMixin {

  double winRate = 0.58;

  late AnimationController avatarController;
  late AnimationController nameController;
  late AnimationController statBoxController;
  late AnimationController statTextController;
  late AnimationController rankController;

  @override
  void initState() {
    super.initState();

    avatarController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    nameController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    statBoxController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    statTextController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    rankController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    Future.delayed(const Duration(milliseconds: 200), () {
      avatarController.forward();
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      nameController.forward();
    });

    Future.delayed(const Duration(milliseconds: 900), () {
      statBoxController.forward();
    });

    Future.delayed(const Duration(milliseconds: 1200), () {
      statTextController.forward();
    });

    Future.delayed(const Duration(milliseconds: 1500), () {
      rankController.forward();
    });
  }

  @override
  void dispose() {
    avatarController.dispose();
    nameController.dispose();
    statBoxController.dispose();
    statTextController.dispose();
    rankController.dispose();
    super.dispose();
  }

  Widget smoothFillBar(double value) {
    return Container(
      height: 20,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeInOut,
            width: 300 * value,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFFD54F),
                  Color(0xFFFFA726),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget statBadge(String label, String value, Color color) {
    return AnimatedBuilder(
      animation: Listenable.merge([statBoxController, statTextController]),
      builder: (context, child) {
        double boxScale = Tween<double>(begin: 0.6, end: 1)
            .animate(CurvedAnimation(parent: statBoxController, curve: Curves.easeOutBack))
            .value;

        double textOpacity = Tween<double>(begin: 0, end: 1)
            .animate(CurvedAnimation(parent: statTextController, curve: Curves.easeIn))
            .value;

        return Transform.scale(
          scale: boxScale,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: color.withOpacity(0.18),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Opacity(
                  opacity: textOpacity,
                  child: Text(label, style: const TextStyle(color: Colors.white70)),
                ),
                const SizedBox(height: 5),
                Opacity(
                  opacity: textOpacity,
                  child: Text(
                    value,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 22),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget rankBox(int rank) {
    Color color;

    if (rank == 1) {
      color = Colors.amber;
    } else if (rank == 2) {
      color = Colors.grey.shade300;
    } else {
      color = Colors.brown.shade300;
    }

    return AnimatedBuilder(
      animation: rankController,
      builder: (context, child) {
        double scale = Tween<double>(begin: 0.5, end: 1)
            .animate(CurvedAnimation(parent: rankController, curve: Curves.easeOutBack))
            .value;

        double fade = Tween<double>(begin: 0, end: 1)
            .animate(CurvedAnimation(parent: rankController, curve: Curves.easeIn))
            .value;

        return Opacity(
          opacity: fade,
          child: Transform.scale(
            scale: scale,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 15),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: color.withOpacity(0.25),
                border: Border.all(color: color, width: 2),
              ),
              child: Text(
                "#$rank",
                style: TextStyle(
                  color: color,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 47, 48, 61),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(0, 45, 131, 145),
        title: const Text(
          "Player Profile",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF1A1A2E),
              Color(0xFF16213E),
              Color(0xFF0F3460),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [

              AnimatedBuilder(
                animation: avatarController,
                builder: (context, child) {
                  double drop = Tween<double>(begin: -80, end: 0)
                      .animate(CurvedAnimation(
                          parent: avatarController, curve: Curves.easeOut))
                      .value;

                  double opacity = Tween<double>(begin: 0, end: 1)
                      .animate(avatarController)
                      .value;

                  return Transform.translate(
                    offset: Offset(0, drop),
                    child: Opacity(
                      opacity: opacity,
                      child: child,
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFFFD54F),
                        Color(0xFFFFA726),
                        Color(0xFFFF6F00),
                      ],
                    ),
                  ),
                  child: const CircleAvatar(
                    radius: 70,
                    backgroundColor: Color.fromARGB(255, 73, 230, 230),
                    child: Icon(Icons.person, size: 70, color: Colors.white54),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              /// PLAYER NAME — now fixed (no email)
              AnimatedBuilder(
                animation: nameController,
                builder: (context, child) {
                  double slide = Tween<double>(begin: 20, end: 0)
                      .animate(CurvedAnimation(
                          parent: nameController, curve: Curves.easeOut))
                      .value;

                  double fade = Tween<double>(begin: 0, end: 1)
                      .animate(nameController)
                      .value;

                  return Transform.translate(
                    offset: Offset(0, slide),
                    child: Opacity(opacity: fade, child: child),
                  );
                },
                child: const Text(
                  "Player Name",   // 👈 Email removed, default shown
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: statBadge("Games", "12", const Color.fromARGB(255, 22, 131, 220))),
                  const SizedBox(width: 10),
                  Expanded(child: statBadge("Wins", "7", const Color.fromARGB(255, 81, 212, 149))),
                  const SizedBox(width: 10),
                  Expanded(child: statBadge("Losses", "5", const Color.fromARGB(255, 244, 70, 70))),
                ],
              ),

              const SizedBox(height: 40),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Win Rate",
                      style: TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 10),
                  smoothFillBar(winRate),
                  const SizedBox(height: 8),
                  Text("${(winRate * 100).toStringAsFixed(0)}%",
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                ],
              ),

              const SizedBox(height: 40),

              rankBox(1),

              const SizedBox(height: 40),

              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 45, vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFFD54F),
                        Color(0xFFFFA726),
                      ],
                    ),
                  ),
                  child: const Text(
                    "Home",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
