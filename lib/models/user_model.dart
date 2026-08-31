class UserModel {
  final String id;
  final String username;
  final String avatarUrl;
  final int elo;
  final String rank; // Grappler, Brawler, Enforcer, Bruiser, Titan, Warlord, Colossus
  final int wins;
  final int losses;
  final int bestStreak;
  final int highestReps;
  final int totalMatches;

  UserModel({
    required this.id,
    required this.username,
    this.avatarUrl = '',
    this.elo = 1000,
    this.rank = 'Grappler',
    this.wins = 0,
    this.losses = 0,
    this.bestStreak = 0,
    this.highestReps = 0,
    this.totalMatches = 0,
  });

  double get winRate {
    if (totalMatches == 0) return 0;
    return (wins / totalMatches) * 100;
  }

  // Rank thresholds (example)
  static String getRankFromElo(int elo) {
    if (elo >= 2200) return 'Colossus';
    if (elo >= 2000) return 'Warlord';
    if (elo >= 1800) return 'Titan';
    if (elo >= 1600) return 'Bruiser';
    if (elo >= 1400) return 'Enforcer';
    if (elo >= 1200) return 'Brawler';
    return 'Grappler';
  }

  static int getNextRankThreshold(String currentRank) {
    switch (currentRank) {
      case 'Grappler': return 1200;
      case 'Brawler': return 1400;
      case 'Enforcer': return 1600;
      case 'Bruiser': return 1800;
      case 'Titan': return 2000;
      case 'Warlord': return 2200;
      default: return 9999;
    }
  }

  UserModel copyWith({
    String? username,
    int? elo,
    String? rank,
    int? wins,
    int? losses,
    int? bestStreak,
    int? highestReps,
    int? totalMatches,
  }) {
    return UserModel(
      id: id,
      username: username ?? this.username,
      avatarUrl: avatarUrl,
      elo: elo ?? this.elo,
      rank: rank ?? this.rank,
      wins: wins ?? this.wins,
      losses: losses ?? this.losses,
      bestStreak: bestStreak ?? this.bestStreak,
      highestReps: highestReps ?? this.highestReps,
      totalMatches: totalMatches ?? this.totalMatches,
    );
  }
}
