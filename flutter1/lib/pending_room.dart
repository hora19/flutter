// pending_room.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'match_data.dart';
import 'upload_result_page.dart';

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

                const Divider(),

                if (match.isJoined)
                  match.isLocked
                      ? _lockedRoomInfo(match)
                      : _editableRoomInfo(match)
                else
                  const Text(
                    "Waiting for player to join...",
                    style: TextStyle(fontSize: 15),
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

  // Locked Room → Win/Lose + Upload + Menu
  Widget _lockedRoomInfo(MatchData match) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top row: Room ID / Password + Menu
        Row(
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
            PopupMenuButton(
              icon: const Icon(Icons.more_vert),
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: "report",
                  child: Text("Report"),
                ),
              ],
              onSelected: (value) {
                if (value == "report") {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Reported")),
                  );
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Win / Lose buttons
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () {
                  setState(() {
                    match.wins += 1;
                  });
                },
                child: const Text("Win"),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  setState(() {
                    match.losses += 1;
                  });
                },
                child: const Text("Lose"),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),

        // Upload Button Box (hide if already uploaded)
        if (!match.hasUploaded)
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.upload_file),
                label: const Text("Upload Result"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => UploadResultPage(
                        match: match,
                        onUploadComplete: () {
                          setState(() {}); // refresh to hide button
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}
