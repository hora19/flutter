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

  /// true if this match is a challenge (so it should go only to Pending Room)
  bool isChallenge;

  /// true if the challenge was declined
  bool isDeclined;

  /// ID or name of the player who is being challenged
  String challengedPlayerId;

  // ✅ Wins & Losses
  int wins;
  int losses;

  // ✅ New field: true if the player has already uploaded result
  bool hasUploaded;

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
    this.isChallenge = false,
    this.isDeclined = false,
    this.challengedPlayerId = '',
    this.wins = 0,
    this.losses = 0,
    this.hasUploaded = false, // ✅ default false
  });
}

// Global lists
List<MatchData> createdMatches = [];
List<MatchData> pendingMatches = [];
List<MatchData> joinedMatches = [];
List<MatchData> completedMatches = [];
List<MatchData> reportedMatches = [];
