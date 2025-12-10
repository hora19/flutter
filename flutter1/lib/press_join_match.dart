import 'package:flutter/material.dart';
import 'match_data.dart';

class PressJoinMatchPage extends StatefulWidget {
  final MatchData match;

  const PressJoinMatchPage({super.key, required this.match});

  @override
  State<PressJoinMatchPage> createState() => _PressJoinMatchPageState();
}

class _PressJoinMatchPageState extends State<PressJoinMatchPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController playerNameController = TextEditingController();
  bool agreeChecked = false;
  bool donePressed = false;

  late AnimationController textAnimationController;
  late Animation<double> textAnimation;

  @override
  void initState() {
    super.initState();

    textAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    textAnimation = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: textAnimationController, curve: Curves.easeIn));
  }

  @override
  void dispose() {
    playerNameController.dispose();
    textAnimationController.dispose();
    super.dispose();
  }

  void lockInfo() {
    if (playerNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter your in-game name!")),
      );
      return;
    }

    if (!agreeChecked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You must agree with the room settings!")),
      );
      return;
    }

    setState(() {
      donePressed = true;
    });

    Navigator.pop(context, true); // Return TRUE to HomePage
  }

  @override
  Widget build(BuildContext context) {
    final match = widget.match;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Join Room"),
        centerTitle: true,
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, null); // null = do NOT remove room
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              match.inGameName,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            infoRow("🎯 Game Type", match.gameType),
            infoRow("⛑️ Headshot Only", match.HeadshotOnly.toString()),
            infoRow("📅 Date", match.date),
            infoRow("⏰ Time", match.time),
            infoRow("🎯 Rounds", match.rounds.toString()),
            infoRow("💰 Entry Fee", match.entryFee.toString()),
            infoRow("🏆 Potential Winning", match.potentialWinning.toString()),
            const SizedBox(height: 20),

            const Text("In-Game Name of Player:", style: TextStyle(fontSize: 16)),
            const SizedBox(height: 5),
            TextField(
              controller: playerNameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter your name",
              ),
              enabled: !donePressed,
            ),
            const SizedBox(height: 20),

            // ✅ Agree checkbox with animated text
            GestureDetector(
              onTap: donePressed
                  ? null
                  : () {
                      setState(() {
                        agreeChecked = !agreeChecked;
                      });
                      agreeChecked
                          ? textAnimationController.forward()
                          : textAnimationController.reverse();
                    },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: agreeChecked ? Colors.green : Colors.white60,
                      width: 1.5),
                ),
                child: Row(
                  children: [
                    Icon(
                      agreeChecked
                          ? Icons.check_circle
                          : Icons.check_circle_outline,
                      color: agreeChecked ? Colors.green : Colors.white70,
                    ),
                    const SizedBox(width: 10),
                    FadeTransition(
                      opacity: textAnimation,
                      child: Text(
                        "Agree with room settings",
                        style: TextStyle(
                            color: agreeChecked ? Colors.green : Colors.white70,
                            fontWeight:
                                agreeChecked ? FontWeight.bold : FontWeight.normal),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            Align(
              alignment: Alignment.center,
              child: ElevatedButton.icon(
                onPressed: donePressed ? null : lockInfo,
                icon: donePressed
                    ? const Icon(Icons.check_circle)
                    : const Icon(Icons.done),
                label: Text(donePressed ? "Locked" : "Done"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: donePressed ? Colors.green : Colors.blue,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 25, vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          const SizedBox(width: 10),
          Text(value,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
