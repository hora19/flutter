// challenges_you_page.dart
import 'package:flutter/material.dart';
import 'match_data.dart';

class ChallengesYouPage extends StatefulWidget {
  final String currentPlayerId; // ID of the logged-in player
  const ChallengesYouPage({super.key, required this.currentPlayerId});

  @override
  State<ChallengesYouPage> createState() => _ChallengesYouPageState();
}

class _ChallengesYouPageState extends State<ChallengesYouPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  List<MatchData> get playerChallenges {
    // Filter only pending matches meant for this player
    return pendingMatches
        .where((match) =>
            match.isChallenge &&
            match.challengedPlayerId == widget.currentPlayerId)
        .toList();
  }

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 600));

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildChallengeCard(MatchData match) {
    return SlideTransition(
      position: _slide,
      child: FadeTransition(
        opacity: _fade,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF6A00FF),
                Color(0xFF9D4DFF),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(
                color: Colors.deepPurpleAccent,
                blurRadius: 12,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.sports_esports, size: 30, color: Colors.purple),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          match.inGameName,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Created by: ${match.inGameName}", // you can replace with creatorName if exists
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          "Time: ${match.time} | Date: ${match.date}",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "+${match.potentialWinning} pts",
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Accept logic
                      setState(() {
                        match.isJoined = true; // mark as accepted
                        // remove from pending if you want
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Challenge Accepted!")),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text("Accept"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      // Decline logic
                      setState(() {
                        match.isDeclined = true;
                      });
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text("Decline Challenge"),
                          content: const Text("Are you sure you want to decline?"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                // remove from pending after 5 seconds
                                Future.delayed(const Duration(seconds: 5), () {
                                  setState(() {
                                    pendingMatches.remove(match);
                                  });
                                });
                              },
                              child: const Text("OK"),
                            ),
                          ],
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                    ),
                    child: const Text("Decline"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0B2E),
      appBar: AppBar(
        title: const Text("Challenges"),
        backgroundColor: const Color(0xFF3D0B7A),
        centerTitle: true,
      ),
      body: playerChallenges.isEmpty
          ? const Center(
              child: Text(
                "No challenges yet!",
                style: TextStyle(color: Colors.white70, fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: playerChallenges.length,
              itemBuilder: (context, index) {
                return buildChallengeCard(playerChallenges[index]);
              },
            ),
    );
  }
}
