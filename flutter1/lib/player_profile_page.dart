import 'package:flutter/material.dart';
import 'top10_players.dart';
import 'package:audioplayers/audioplayers.dart';
import 'create_challenge_page.dart'; // Import the new challenge page

class PlayerProfilePage extends StatefulWidget {
  final Player player;

  const PlayerProfilePage({super.key, required this.player});

  @override
  State<PlayerProfilePage> createState() => _PlayerProfilePageState();
}

class _PlayerProfilePageState extends State<PlayerProfilePage>
    with TickerProviderStateMixin {

  final AudioPlayer _audioPlayer = AudioPlayer();

  late AnimationController _rainController;
  late AnimationController _rankColorController;
  bool showButtons = false;

  late Animation<Offset> _slideName;
  late Animation<Offset> _slideRank;
  late Animation<Offset> _slideWR;
  late Animation<Offset> _slideProgress;

  late Animation<double> _fadeName;
  late Animation<double> _fadeRank;
  late Animation<double> _fadeWR;
  late Animation<double> _fadeProgress;

  @override
  void initState() {
    super.initState();

    _rainController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));

    _slideName = Tween(begin: const Offset(0, -0.5), end: Offset.zero)
        .animate(CurvedAnimation(parent: _rainController, curve: const Interval(0.0, 0.3)));
    _slideRank = Tween(begin: const Offset(0, -0.5), end: Offset.zero)
        .animate(CurvedAnimation(parent: _rainController, curve: const Interval(0.2, 0.5)));
    _slideWR = Tween(begin: const Offset(0, -0.5), end: Offset.zero)
        .animate(CurvedAnimation(parent: _rainController, curve: const Interval(0.4, 0.7)));
    _slideProgress = Tween(begin: const Offset(0, -0.5), end: Offset.zero)
        .animate(CurvedAnimation(parent: _rainController, curve: const Interval(0.6, 1.0)));

    _fadeName = CurvedAnimation(parent: _rainController, curve: const Interval(0.0, 0.3));
    _fadeRank = CurvedAnimation(parent: _rainController, curve: const Interval(0.2, 0.5));
    _fadeWR = CurvedAnimation(parent: _rainController, curve: const Interval(0.4, 0.7));
    _fadeProgress = CurvedAnimation(parent: _rainController, curve: const Interval(0.6, 1.0));

    _rainController.addStatusListener((status) {
      if (status == AnimationStatus.forward) _playDropSound();
      if (status == AnimationStatus.completed) {
        // show buttons after rain animation
        setState(() => showButtons = true);
      }
    });

    _rainController.forward();

    _rankColorController =
        AnimationController(vsync: this, duration: const Duration(seconds: 3))
          ..repeat(reverse: true);
  }

  void _playDropSound() async {
    await _audioPlayer.play(
      AssetSource('sounds/drop_sound.mp3.mp3'),
    );
  }

  @override
  void dispose() {
    _rainController.dispose();
    _rankColorController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  LinearGradient getRankGradient(int rank, double shift) {
    switch (rank) {
      case 1:
        return LinearGradient(
          colors: [
            Colors.amber.shade400,
            Colors.yellow.shade300,
            Colors.amber.shade400,
          ],
          begin: Alignment(-1 + shift, -1),
          end: Alignment(1 + shift, 1),
        );
      case 2:
        return LinearGradient(
          colors: [
            Colors.grey.shade400,
            Colors.grey.shade200,
            Colors.grey.shade400,
          ],
          begin: Alignment(-1 + shift, -1),
          end: Alignment(1 + shift, 1),
        );
      case 3:
        return LinearGradient(
          colors: [
            Colors.brown.shade500,
            Colors.brown.shade300,
            Colors.brown.shade500,
          ],
          begin: Alignment(-1 + shift, -1),
          end: Alignment(1 + shift, 1),
        );
      default:
        return const LinearGradient(
          colors: [Colors.white, Colors.white],
        );
    }
  }

  String getNeededToReachAbove() {
    final rank = widget.player.rank;
    if (rank == 1) return "You are Rank #1 — top of the leaderboard!";

    final index = topPlayers.indexWhere(
        (p) => p.name == widget.player.name && p.rank == widget.player.rank);

    if (index <= 0) return "Already highest ranked";

    final above = topPlayers[index - 1];
    final diff = above.winRate - widget.player.winRate;

    if (diff <= 0) return "Very close — check tie-breakers";

    return "${diff.toStringAsFixed(1)}% more win rate to reach Rank #${above.rank}";
  }

  @override
  Widget build(BuildContext context) {
    final player = widget.player;

    return Scaffold(
      appBar: AppBar(
        title: Text(player.name),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: AnimatedBuilder(
        animation: _rankColorController,
        builder: (context, child) {
          final shift = _rankColorController.value * 2 - 1;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white,
                  child: ClipOval(
                    child: Image.asset(
                      player.photoUrl,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(Icons.person,
                            size: 60, color: Colors.grey.shade400);
                      },
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                buildRainCard("Player Name", player.name, _slideName, _fadeName),
                buildRankCard(player.rank, shift),
                buildRainCard("Win Rate", "${player.winRate}%", _slideWR, _fadeWR),
                buildRainCard("Progress", getNeededToReachAbove(), _slideProgress, _fadeProgress),

                const SizedBox(height: 20),

                // Animated container for buttons
                AnimatedSize(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutBack,
                  child: showButtons
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ShinyButton(
                              text: "Challenge Player",
                              gradient: const LinearGradient(
                                  colors: [Colors.deepPurpleAccent, Colors.purpleAccent]),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        CreateChallengePage(challengedPlayer: player),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(width: 20),
                            ShinyButton(
                              text: "Total Points",
                              gradient: const LinearGradient(colors: [Colors.amber, Colors.yellowAccent]),
                              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Total points: ${player.winRate}"))),
                            ),
                          ],
                        )
                      : const SizedBox(height: 0),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildRainCard(String title, String value, Animation<Offset> slide, Animation<double> fade) {
    return FadeTransition(
      opacity: fade,
      child: SlideTransition(
        position: slide,
        child: infoCard(title, value),
      ),
    );
  }

  Widget buildRankCard(int rank, double shift) {
    final gradient = getRankGradient(rank, shift);

    return FadeTransition(
      opacity: _fadeRank,
      child: SlideTransition(
        position: _slideRank,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Text("Rank : ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Expanded(child: Text("#$rank", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
            ],
          ),
        ),
      ),
    );
  }

  Widget infoCard(String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.92),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text("$title : ", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}

class ShinyButton extends StatelessWidget {
  final String text;
  final Gradient gradient;
  final VoidCallback onTap;

  const ShinyButton({super.key, required this.text, required this.gradient, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [const BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 2))],
        ),
        child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }
}
