// pending_room.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'match_data.dart';
class PendingRoomPage extends StatefulWidget {
  final VoidCallback onUpdate;
  const PendingRoomPage({super.key, required this.onUpdate});

  @override
  State<PendingRoomPage> createState() => _PendingRoomPageState();
}

class _PendingRoomPageState extends State<PendingRoomPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rooms"),
        backgroundColor: Colors.amber,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Pending"),
            Tab(text: "Joined"),
            Tab(text: "Completed"),
            Tab(text: "Reported"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          buildListView(
            pendingMatches,
            "No pending rooms yet!",
            Colors.white,
            isPending: true,
          ),
          buildListView(joinedMatches, "No joined rooms yet!", Colors.green[50]),
          buildListView(completedMatches, "No completed rooms yet!", Colors.blue[50]),
          buildListView(reportedMatches, "No reported rooms yet!", Colors.red[50]),
        ],
      ),
    );
  }

  Widget buildListView(
    List<MatchData> list,
    String emptyText,
    Color? bgColor, {
    bool isPending = false,
  }) {
    if (list.isEmpty) {
      return Center(
        child: Text(
          emptyText,
          style: const TextStyle(fontSize: 18, color: Colors.black54),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final match = list[index];

        return Card(
          elevation: 3,
          color: match.isJoined ? Colors.green[200] : bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  match.inGameName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text("👥 Team: ${match.gameType}"),
                Text("⛑️ Headshot Only: ${match.HeadshotOnly}"),
                Text("📅 Date: ${match.date}"),
                Text("⏰ Time: ${match.time}"),
                Text("🎯 Rounds: ${match.rounds}"),
                Text("💰 Entry Fee: ${match.entryFee}"),
                Text("🏆 Potential Winning: ${match.potentialWinning}"),
                const SizedBox(height: 10),

                // ONLY ONE PLACE WILL USE JOIN BUTTON (HOME PAGE)
                // NO JOIN BUTTON HERE IN PENDING

                const Divider(),

                // When player has joined → turn green and show editable boxes
                if (match.isJoined)
                  match.isLocked
                      ? _lockedRoomInfo(match)
                      : _editableRoomInfo(match)
                else
                  Text(
                    "Waiting for player to join...",
                    style: const TextStyle(fontSize: 15),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Fields to enter Room ID & PASS
  Widget _editableRoomInfo(MatchData match) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: const InputDecoration(
            labelText: 'Room ID',
            hintText: 'Enter Room ID',
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (val) => match.roomId = val,
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: const InputDecoration(
            labelText: 'Password',
            hintText: 'Enter Password',
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (val) => match.roomPassword = val,
        ),
        const SizedBox(height: 10),

        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.check),
            label: const Text("Done"),
            onPressed: () {
              if (match.roomId.isEmpty || match.roomPassword.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Enter both Room ID & Password"),
                  ),
                );
                return;
              }

              setState(() {
                match.isLocked = true;
              });
            },
          ),
        ),
      ],
    );
  }

  // After pressing DONE → show locked info
  Widget _lockedRoomInfo(MatchData match) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Room ID: ${match.roomId}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              "Password: ${match.roomPassword}",
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
        const Icon(Icons.check_circle, color: Colors.green, size: 30),
      ],
    );
  }
}
