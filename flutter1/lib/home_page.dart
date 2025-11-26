// home_page.dart
import 'package:flutter/material.dart';
import 'match_data.dart';
import 'choice_clip.dart';
import 'pending_room.dart';
import 'press_join_match.dart';
import 'animated_gradient_card.dart';
import 'points_add.dart';
import 'custom_drawer.dart';
import 'top_players_page.dart'; // import the new top players page

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int points = 0;

  final Gradient actionGradient = const LinearGradient(
    colors: [Color(0xFF4079FF), Color(0xFF40FFAA)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  void refreshPage() {
    setState(() {});
  }

  void onJoinMatch(MatchData match) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => PressJoinMatchPage(match: match),
      ),
    );

    if (result == true) {
      setState(() {
        // Mark the room as joined
        match.isJoined = true;

        // Remove from HomePage createdMatches
        createdMatches.remove(match);

        // Add to pendingMatches
        if (!pendingMatches.contains(match)) pendingMatches.add(match);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B0F33),
        title: const Text(
          "Home Page",
          style: TextStyle(
              fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: PointsAddButton(
              points: points,
              onPointsAdded: (value) {
                setState(() {
                  points += value;
                });
              },
            ),
          ),
        ],
      ),
      drawer: const CustomDrawer(),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                buildTopButton(
                  text: "Created Room",
                  color: Colors.amber,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            PendingRoomPage(onUpdate: refreshPage),
                      ),
                    );
                  },
                ),
                buildTopButton(
                  text: "Create",
                  color: Colors.deepOrangeAccent,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => const ChoiceClip(),
                    ).then((_) => setState(() {}));
                  },
                ),
                buildTopButton(
                  text: "Top Players",
                  color: Colors.lightBlueAccent,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TopPlayersPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: createdMatches.isEmpty
                ? const Center(
                    child: Text(
                      "No rooms created yet!",
                      style: TextStyle(fontSize: 18, color: Colors.black54),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: createdMatches.length,
                    itemBuilder: (context, index) {
                      final match = createdMatches[index];

                      return StaticDarkCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AnimatedGradientText(
                              match.inGameName,
                              gradient: actionGradient,
                              style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Text("👥 ",
                                    style: TextStyle(color: Colors.white)),
                                AnimatedGradientText("Team: ${match.gameType}",
                                    gradient: actionGradient,
                                    style: const TextStyle(
                                        fontSize: 17, color: Colors.white)),
                              ],
                            ),
                            Row(
                              children: [
                                const Text("⛑️ ",
                                    style: TextStyle(color: Colors.white)),
                                AnimatedGradientText(
                                    "Headshot Only: ${match.HeadshotOnly}",
                                    gradient: actionGradient,
                                    style: const TextStyle(
                                        fontSize: 17, color: Colors.white)),
                              ],
                            ),
                            Row(
                              children: [
                                const Text("📅 ",
                                    style: TextStyle(color: Colors.white)),
                                AnimatedGradientText("Date: ${match.date}",
                                    gradient: actionGradient,
                                    style: const TextStyle(
                                        fontSize: 17, color: Colors.white)),
                              ],
                            ),
                            Row(
                              children: [
                                const Text("⏰ ",
                                    style: TextStyle(color: Colors.white)),
                                AnimatedGradientText("Time: ${match.time}",
                                    gradient: actionGradient,
                                    style: const TextStyle(
                                        fontSize: 17, color: Colors.white)),
                              ],
                            ),
                            Row(
                              children: [
                                const Text("🎯 ",
                                    style: TextStyle(color: Colors.white)),
                                AnimatedGradientText("Rounds: ${match.rounds}",
                                    gradient: actionGradient,
                                    style: const TextStyle(
                                        fontSize: 17, color: Colors.white)),
                              ],
                            ),
                            Row(
                              children: [
                                const Text("💰 ",
                                    style: TextStyle(color: Colors.white)),
                                AnimatedGradientText(
                                    "Entry Fee: ${match.entryFee}",
                                    gradient: actionGradient,
                                    style: const TextStyle(
                                        fontSize: 17, color: Colors.white)),
                              ],
                            ),
                            Row(
                              children: [
                                const Text("🏆 ",
                                    style: TextStyle(color: Colors.white)),
                                AnimatedGradientText(
                                    "Potential Winning: ${match.potentialWinning}",
                                    gradient: actionGradient,
                                    style: const TextStyle(
                                        fontSize: 17, color: Colors.white)),
                              ],
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () => onJoinMatch(match),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 12),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                ),
                                child: const Text(
                                  "Join Match",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget buildTopButton({
    required String text,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            elevation: 6,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          child: Text(
            text,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
