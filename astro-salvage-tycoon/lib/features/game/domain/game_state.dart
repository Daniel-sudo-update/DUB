/// Core game state model
class GameState {
  // Resources
  final double scrap;
  final int credits;
  final int plasma;
  final int starCores;

  // Lifetime stats (for prestige and achievements)
  final int lifetimeScrapCollected;
  final int lifetimeCreditsEarned;
  final int totalTaps;
  final int totalDronesPurchased;
  final int totalUpgradesPurchased;
  final int totalSectorsUnlocked;
  final int totalPrestigeCompleted;
  final int totalAdsWatched;
  final int totalPurchasesSimulated;

  // Progression
  final Map<String, int> upgrades; // upgradeId -> level
  final List<String> unlockedSectors; // sector IDs
  final String activeSectorId;
  final Map<String, int> research; // researchId -> level

  // Stats for missions/achievements
  final int cargoSoldCount;
  final int missionsCompleted;
  final int achievementsClaimed;
  final int dailyRewardsClaimed;
  final int cosmeticsUnlocked;

  // Timestamps
  final int lastSeenTimestamp; // UTC seconds
  final int? lastDailyRewardClaim; // UTC timestamp
  final int? lastMissionRefresh; // UTC timestamp

  // Tutorial
  final bool tutorialCompleted;

  // Schema version for migrations
  final int schemaVersion;

  const GameState({
    this.scrap = 0,
    this.credits = 100,
    this.plasma = 0,
    this.starCores = 0,
    this.lifetimeScrapCollected = 0,
    this.lifetimeCreditsEarned = 0,
    this.totalTaps = 0,
    this.totalDronesPurchased = 0,
    this.totalUpgradesPurchased = 0,
    this.totalSectorsUnlocked = 1,
    this.totalPrestigeCompleted = 0,
    this.totalAdsWatched = 0,
    this.totalPurchasesSimulated = 0,
    Map<String, int>? upgrades,
    List<String>? unlockedSectors,
    this.activeSectorId = 'junk_belt',
    Map<String, int>? research,
    this.cargoSoldCount = 0,
    this.missionsCompleted = 0,
    this.achievementsClaimed = 0,
    this.dailyRewardsClaimed = 0,
    this.cosmeticsUnlocked = 1, // Default theme
    this.lastSeenTimestamp = 0,
    this.lastDailyRewardClaim,
    this.lastMissionRefresh,
    this.tutorialCompleted = false,
    this.schemaVersion = 1,
  })  : upgrades = upgrades ?? {},
        unlockedSectors = unlockedSectors ?? ['junk_belt'],
        research = research ?? {};

  GameState copyWith({
    double? scrap,
    int? credits,
    int? plasma,
    int? starCores,
    int? lifetimeScrapCollected,
    int? lifetimeCreditsEarned,
    int? totalTaps,
    int? totalDronesPurchased,
    int? totalUpgradesPurchased,
    int? totalSectorsUnlocked,
    int? totalPrestigeCompleted,
    int? totalAdsWatched,
    int? totalPurchasesSimulated,
    Map<String, int>? upgrades,
    List<String>? unlockedSectors,
    String? activeSectorId,
    Map<String, int>? research,
    int? cargoSoldCount,
    int? missionsCompleted,
    int? achievementsClaimed,
    int? dailyRewardsClaimed,
    int? cosmeticsUnlocked,
    int? lastSeenTimestamp,
    int? lastDailyRewardClaim,
    int? lastMissionRefresh,
    bool? tutorialCompleted,
    int? schemaVersion,
  }) {
    return GameState(
      scrap: scrap ?? this.scrap,
      credits: credits ?? this.credits,
      plasma: plasma ?? this.plasma,
      starCores: starCores ?? this.starCores,
      lifetimeScrapCollected: lifetimeScrapCollected ?? this.lifetimeScrapCollected,
      lifetimeCreditsEarned: lifetimeCreditsEarned ?? this.lifetimeCreditsEarned,
      totalTaps: totalTaps ?? this.totalTaps,
      totalDronesPurchased: totalDronesPurchased ?? this.totalDronesPurchased,
      totalUpgradesPurchased: totalUpgradesPurchased ?? this.totalUpgradesPurchased,
      totalSectorsUnlocked: totalSectorsUnlocked ?? this.totalSectorsUnlocked,
      totalPrestigeCompleted: totalPrestigeCompleted ?? this.totalPrestigeCompleted,
      totalAdsWatched: totalAdsWatched ?? this.totalAdsWatched,
      totalPurchasesSimulated: totalPurchasesSimulated ?? this.totalPurchasesSimulated,
      upgrades: upgrades ?? this.upgrades,
      unlockedSectors: unlockedSectors ?? this.unlockedSectors,
      activeSectorId: activeSectorId ?? this.activeSectorId,
      research: research ?? this.research,
      cargoSoldCount: cargoSoldCount ?? this.cargoSoldCount,
      missionsCompleted: missionsCompleted ?? this.missionsCompleted,
      achievementsClaimed: achievementsClaimed ?? this.achievementsClaimed,
      dailyRewardsClaimed: dailyRewardsClaimed ?? this.dailyRewardsClaimed,
      cosmeticsUnlocked: cosmeticsUnlocked ?? this.cosmeticsUnlocked,
      lastSeenTimestamp: lastSeenTimestamp ?? this.lastSeenTimestamp,
      lastDailyRewardClaim: lastDailyRewardClaim ?? this.lastDailyRewardClaim,
      lastMissionRefresh: lastMissionRefresh ?? this.lastMissionRefresh,
      tutorialCompleted: tutorialCompleted ?? this.tutorialCompleted,
      schemaVersion: schemaVersion ?? this.schemaVersion,
    );
  }

  /// Create a fresh game state for new players
  factory GameState.newGame() {
    return GameState(
      lastSeenTimestamp: DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000,
    );
  }

  /// Create a prestige reset state (keeps certain progress)
  GameState applyPrestige(int earnedStarCores) {
    return GameState(
      scrap: 0,
      credits: 100,
      plasma: plasma, // Keep plasma
      starCores: starCores + earnedStarCores,
      lifetimeScrapCollected: lifetimeScrapCollected,
      lifetimeCreditsEarned: lifetimeCreditsEarned,
      totalTaps: totalTaps,
      totalDronesPurchased: 0,
      totalUpgradesPurchased: totalUpgradesPurchased,
      totalSectorsUnlocked: totalSectorsUnlocked,
      totalPrestigeCompleted: totalPrestigeCompleted + 1,
      totalAdsWatched: totalAdsWatched,
      totalPurchasesSimulated: totalPurchasesSimulated,
      upgrades: {}, // Reset upgrades
      unlockedSectors: ['junk_belt'], // Reset to first sector
      activeSectorId: 'junk_belt',
      research: research, // Keep research
      cargoSoldCount: 0,
      missionsCompleted: missionsCompleted,
      achievementsClaimed: achievementsClaimed,
      dailyRewardsClaimed: dailyRewardsClaimed,
      cosmeticsUnlocked: cosmeticsUnlocked, // Keep cosmetics
      lastSeenTimestamp: DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000,
      lastDailyRewardClaim: lastDailyRewardClaim,
      lastMissionRefresh: lastMissionRefresh,
      tutorialCompleted: tutorialCompleted,
      schemaVersion: schemaVersion,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'scrap': scrap,
      'credits': credits,
      'plasma': plasma,
      'starCores': starCores,
      'lifetimeScrapCollected': lifetimeScrapCollected,
      'lifetimeCreditsEarned': lifetimeCreditsEarned,
      'totalTaps': totalTaps,
      'totalDronesPurchased': totalDronesPurchased,
      'totalUpgradesPurchased': totalUpgradesPurchased,
      'totalSectorsUnlocked': totalSectorsUnlocked,
      'totalPrestigeCompleted': totalPrestigeCompleted,
      'totalAdsWatched': totalAdsWatched,
      'totalPurchasesSimulated': totalPurchasesSimulated,
      'upgrades': upgrades,
      'unlockedSectors': unlockedSectors,
      'activeSectorId': activeSectorId,
      'research': research,
      'cargoSoldCount': cargoSoldCount,
      'missionsCompleted': missionsCompleted,
      'achievementsClaimed': achievementsClaimed,
      'dailyRewardsClaimed': dailyRewardsClaimed,
      'cosmeticsUnlocked': cosmeticsUnlocked,
      'lastSeenTimestamp': lastSeenTimestamp,
      'lastDailyRewardClaim': lastDailyRewardClaim,
      'lastMissionRefresh': lastMissionRefresh,
      'tutorialCompleted': tutorialCompleted,
      'schemaVersion': schemaVersion,
    };
  }

  factory GameState.fromJson(Map<String, dynamic> json) {
    return GameState(
      scrap: (json['scrap'] ?? 0).toDouble(),
      credits: json['credits'] ?? 100,
      plasma: json['plasma'] ?? 0,
      starCores: json['starCores'] ?? 0,
      lifetimeScrapCollected: json['lifetimeScrapCollected'] ?? 0,
      lifetimeCreditsEarned: json['lifetimeCreditsEarned'] ?? 0,
      totalTaps: json['totalTaps'] ?? 0,
      totalDronesPurchased: json['totalDronesPurchased'] ?? 0,
      totalUpgradesPurchased: json['totalUpgradesPurchased'] ?? 0,
      totalSectorsUnlocked: json['totalSectorsUnlocked'] ?? 1,
      totalPrestigeCompleted: json['totalPrestigeCompleted'] ?? 0,
      totalAdsWatched: json['totalAdsWatched'] ?? 0,
      totalPurchasesSimulated: json['totalPurchasesSimulated'] ?? 0,
      upgrades: Map<String, int>.from(json['upgrades'] ?? {}),
      unlockedSectors: List<String>.from(json['unlockedSectors'] ?? ['junk_belt']),
      activeSectorId: json['activeSectorId'] ?? 'junk_belt',
      research: Map<String, int>.from(json['research'] ?? {}),
      cargoSoldCount: json['cargoSoldCount'] ?? 0,
      missionsCompleted: json['missionsCompleted'] ?? 0,
      achievementsClaimed: json['achievementsClaimed'] ?? 0,
      dailyRewardsClaimed: json['dailyRewardsClaimed'] ?? 0,
      cosmeticsUnlocked: json['cosmeticsUnlocked'] ?? 1,
      lastSeenTimestamp: json['lastSeenTimestamp'] ?? 0,
      lastDailyRewardClaim: json['lastDailyRewardClaim'],
      lastMissionRefresh: json['lastMissionRefresh'],
      tutorialCompleted: json['tutorialCompleted'] ?? false,
      schemaVersion: json['schemaVersion'] ?? 1,
    );
  }
}
