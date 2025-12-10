// top10_players.dart

class Player {
  final String name;
  final String photoUrl; // asset or network image
  final int rank;
  final double winRate;

  Player({
    required this.name,
    required this.photoUrl,
    required this.rank,
    required this.winRate,
  });
}

// Top 10 players list
List<Player> topPlayers = [
  Player(name: "Player 1", photoUrl: "assets/player1.png", rank: 1, winRate: 95.0),
  Player(name: "Player 2", photoUrl: "assets/player2.png", rank: 2, winRate: 90.0),
  Player(name: "Player 3", photoUrl: "assets/player3.png", rank: 3, winRate: 88.5),
  Player(name: "Player 4", photoUrl: "assets/player4.png", rank: 4, winRate: 87.0),
  Player(name: "Player 5", photoUrl: "assets/player5.png", rank: 5, winRate: 85.0),
  Player(name: "Player 6", photoUrl: "assets/player6.png", rank: 6, winRate: 83.0),
  Player(name: "Player 7", photoUrl: "assets/player7.png", rank: 7, winRate: 82.0),
  Player(name: "Player 8", photoUrl: "assets/player8.png", rank: 8, winRate: 80.0),
  Player(name: "Player 9", photoUrl: "assets/player9.png", rank: 9, winRate: 78.5),
  Player(name: "Player 10", photoUrl: "assets/player10.png", rank: 10, winRate: 77.0),
];
