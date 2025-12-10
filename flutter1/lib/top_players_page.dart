// top_players_page.dart
import 'package:flutter/material.dart';
import 'top10_players.dart';
import 'player_profile_page.dart'; // import profile page to navigate

class TopBestPlayerPage extends StatefulWidget {
  const TopBestPlayerPage({super.key}); // no player needed

  @override
  State<TopBestPlayerPage> createState() => _TopBestPlayerPageState();
}

class _TopBestPlayerPageState extends State<TopBestPlayerPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 3))
          ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  LinearGradient getGradient(int rank, double shift) {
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
            Colors.grey.shade300,
            Colors.grey.shade400,
          ],
          begin: Alignment(-1 + shift, -1),
          end: Alignment(1 + shift, 1),
        );
      case 3:
        return LinearGradient(
          colors: [
            Colors.brown.shade400,
            Colors.brown.shade300,
            Colors.brown.shade400,
          ],
          begin: Alignment(-1 + shift, -1),
          end: Alignment(1 + shift, 1),
        );
      default:
        return LinearGradient(
          colors: [
            Colors.purple.shade300,
            Colors.purple.shade100,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }

  Color getGlowColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amberAccent.withOpacity(0.6);
      case 2:
        return Colors.grey.shade300.withOpacity(0.6);
      case 3:
        return Colors.brown.shade300.withOpacity(0.6);
      default:
        return Colors.transparent;
    }
  }

  Widget buildPlayerCard(int index, double shift) {
    final player = topPlayers[index];
    final gradient = getGradient(player.rank, shift);
    final glow = getGlowColor(player.rank);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PlayerProfilePage(player: player),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: glow,
              blurRadius: 12,
              spreadRadius: 2,
            ),
            const BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: ListTile(
          leading: CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            child: ClipOval(
              child: Image.asset(
                player.photoUrl,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.person,
                    size: 36,
                    color: Colors.grey.shade400,
                  );
                },
              ),
            ),
          ),
          title: Text(
            player.name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: player.rank <= 3 ? Colors.white : Colors.black87,
            ),
          ),
          subtitle: Text(
            "Win Rate: ${player.winRate}%",
            style: TextStyle(
              color: player.rank <= 3 ? Colors.white70 : Colors.black54,
            ),
          ),
          trailing: Text(
            "#${player.rank}",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: player.rank <= 3 ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("         Top Best Players"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final shift = _controller.value * 2 - 1;
          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: topPlayers.length,
            itemBuilder: (context, index) {
              return buildPlayerCard(index, shift);
            },
          );
        },
      ),
    );
  }
}
