// match_data.dart
class MatchData {
  final String inGameName;
  final String gameType;
  final String HeadshotOnly;
  final String date;
  final String time;
  final int rounds;
  final int entryFee;
  final int potentialWinning;

  String roomId;
  String roomPassword;

  /// true when some player has joined this match (used to show boxes / green card)
  bool isJoined;

  /// name of joined player (optional)
  String joinedPlayerName;

  /// true after creator fills ID/password and taps Done — locks fields
  bool isLocked;

  MatchData({
    required this.inGameName,
    required this.gameType,
    required this.HeadshotOnly,
    required this.date,
    required this.time,
    required this.rounds,
    required this.entryFee,
    required this.potentialWinning,
    this.roomId = '',
    this.roomPassword = '',
    this.isJoined = false,
    this.joinedPlayerName = '',
    this.isLocked = false,
  });
}

// Global lists
List<MatchData> createdMatches = [];
List<MatchData> pendingMatches = [];
List<MatchData> joinedMatches = [];
List<MatchData> completedMatches = [];
List<MatchData> reportedMatches = [];
