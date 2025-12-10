// challenge_data.dart
class ChallengeData {
  final String challengedPlayerName;
  final String entryFee;
  final int rounds;
  final String notes;

  ChallengeData({
    required this.challengedPlayerName,
    required this.entryFee,
    required this.rounds,
    required this.notes,
  });
}

// temporary list to store challenges
List<ChallengeData> challengeList = [];
