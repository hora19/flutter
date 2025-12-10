// create_challenge_page.dart
import 'package:flutter/material.dart';
import 'package:flutter1/top10_players.dart';
import 'choice_clip.dart'; // Reuse your ChoiceClip UI

class CreateChallengePage extends StatelessWidget {
  final Player challengedPlayer;

  const CreateChallengePage({super.key, required this.challengedPlayer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("You're Challenging to ${challengedPlayer.name}"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: const ChoiceClip(), // reuse your existing ChoiceClip UI
    );
  }
}
