import 'package:flutter/material.dart';
import 'match_data.dart';

class JoinedRoomPage extends StatefulWidget {
  final VoidCallback onUpdate;
  const JoinedRoomPage({super.key, required this.onUpdate});

  @override
  State<JoinedRoomPage> createState() => _JoinedRoomPageState();
}

class _JoinedRoomPageState extends State<JoinedRoomPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4FF),
      appBar: AppBar(
        title: const Text("Joined Rooms"),
        backgroundColor: Colors.lightBlue,
        centerTitle: true,
      ),
      body: joinedMatches.isEmpty
          ? const Center(
              child: Text(
                "No joined rooms yet!",
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: joinedMatches.length,
              itemBuilder: (context, index) {
                final match = joinedMatches[index];
                return Card(
                  elevation: 3,
                  color: Colors.green[100],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(match.inGameName,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text("👥 Team: ${match.gameType}"),
                        Text("🎯 Rounds: ${match.rounds}"),
                        Text("📅 Date: ${match.date}"),
                        Text("⏰ Time: ${match.time}"),
                        Text("💰 Entry Fee: ${match.entryFee}"),
                        Text("🏆 Potential Winning: ${match.potentialWinning}"),
                        const SizedBox(height: 20),
                        const Divider(),
                        Text("Room ID: ${match.roomId.isEmpty ? '---' : match.roomId}"),
                        Text("Password: ${match.roomPassword.isEmpty ? '---' : match.roomPassword}"),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
