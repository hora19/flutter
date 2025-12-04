import 'package:flutter/material.dart';
import 'match_data.dart';

class PressJoinMatchPage extends StatefulWidget {
  final MatchData match;

  const PressJoinMatchPage({super.key, required this.match});

  @override
  State<PressJoinMatchPage> createState() => _PressJoinMatchPageState();
}

class _PressJoinMatchPageState extends State<PressJoinMatchPage> {
  final TextEditingController playerNameController = TextEditingController();
  bool headshotChecked = false;
  bool teamChecked = false;
  bool donePressed = false;

  @override
  void dispose() {
    playerNameController.dispose();
    super.dispose();
  }

  void lockInfo() {
    if (playerNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter your in-game name!")),
      );
      return;
    }

    setState(() {
      donePressed = true;
    });

    // Return TRUE to HomePage so it knows user submitted
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final match = widget.match;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Join Room"),
        centerTitle: true,
        backgroundColor: Colors.green,

        // User presses back button
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, null); // return null = do NOT remove room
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

            infoRow("👥 Team", match.gameType),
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
                  border: OutlineInputBorder(), hintText: "Enter your name"),
              enabled: !donePressed,
            ),
            const SizedBox(height: 20),

            CheckboxListTile(
              title: Text("Headshot Only: ${match.HeadshotOnly}"),
              value: headshotChecked,
              onChanged: donePressed ? null : (val) => setState(() => headshotChecked = val!),
            ),
            CheckboxListTile(
              title: Text("Team: ${match.gameType}"),
              value: teamChecked,
              onChanged: donePressed ? null : (val) => setState(() => teamChecked = val!),
            ),

            const SizedBox(height: 20),

            Align(
              alignment: Alignment.center,
              child: ElevatedButton.icon(
                onPressed: donePressed ? null : lockInfo,
                icon: donePressed ? const Icon(Icons.check_circle) : const Icon(Icons.done),
                label: Text(donePressed ? "Locked" : "Done"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: donePressed ? Colors.green : Colors.blue,
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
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
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          const SizedBox(width: 10),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
