import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/storage/save_repository.dart';
import '../domain/game_state.dart';

/// Provider for the save repository
final saveRepositoryProvider = Provider<SaveRepository>((ref) {
  return SaveRepository();
});

/// Game state notifier provider
final gameStateNotifierProvider = StateNotifierProvider<GameStateNotifier, GameState>((ref) {
  return GameStateNotifier(ref.watch(saveRepositoryProvider));
});

class GameStateNotifier extends StateNotifier<GameState> {
  final SaveRepository _saveRepository;
  bool _isLoading = true;
  bool _hasError = false;

  GameStateNotifier(this._saveRepository) : super(GameState.newGame()) {
    _loadGame();
  }

  bool get isLoading => _isLoading;
  bool get hasError => _hasError;

  /// Load game from storage
  Future<void> _loadGame() async {
    try {
      final savedState = await _saveRepository.load();
      if (savedState != null) {
        state = savedState;
      } else {
        state = GameState.newGame();
      }
    } catch (e) {
      _hasError = true;
      state = GameState.newGame();
    } finally {
      _isLoading = false;
    }
  }

  /// Save game to storage
  Future<bool> saveGame() async {
    final updatedState = state.copyWith(
      lastSeenTimestamp: DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000,
    );
    state = updatedState;
    return await _saveRepository.save(updatedState);
  }

  /// Reset game to fresh state
  Future<void> resetGame() async {
    state = GameState.newGame();
    await _saveRepository.clear();
  }

  /// Add scrap
  void addScrap(double amount) {
    state = state.copyWith(
      scrap: state.scrap + amount,
      lifetimeScrapCollected: state.lifetimeScrapCollected + amount.toInt(),
    );
  }

  /// Spend scrap
  bool spendScrap(double amount) {
    if (state.scrap < amount) return false;
    state = state.copyWith(scrap: state.scrap - amount);
    return true;
  }

  /// Add credits
  void addCredits(int amount) {
    state = state.copyWith(
      credits: state.credits + amount,
      lifetimeCreditsEarned: state.lifetimeCreditsEarned + amount,
    );
  }

  /// Spend credits
  bool spendCredits(int amount) {
    if (state.credits < amount) return false;
    state = state.copyWith(credits: state.credits - amount);
    return true;
  }

  /// Add plasma
  void addPlasma(int amount) {
    state = state.copyWith(plasma: state.plasma + amount);
  }

  /// Spend plasma
  bool spendPlasma(int amount) {
    if (state.plasma < amount) return false;
    state = state.copyWith(plasma: state.plasma - amount);
    return true;
  }

  /// Record a tap
  void recordTap() {
    state = state.copyWith(totalTaps: state.totalTaps + 1);
  }

  /// Get upgrade level
  int getUpgradeLevel(String upgradeId) {
    return state.upgrades[upgradeId] ?? 0;
  }

  /// Purchase upgrade
  bool purchaseUpgrade(String upgradeId) {
    final currentLevel = getUpgradeLevel(upgradeId);
    state = state.copyWith(
      upgrades: {...state.upgrades, upgradeId: currentLevel + 1},
      totalUpgradesPurchased: state.totalUpgradesPurchased + 1,
    );
    return true;
  }

  /// Get research level
  int getResearchLevel(String researchId) {
    return state.research[researchId] ?? 0;
  }

  /// Purchase research
  bool purchaseResearch(String researchId) {
    final currentLevel = getResearchLevel(researchId);
    state = state.copyWith(
      research: {...state.research, researchId: currentLevel + 1},
    );
    return true;
  }

  /// Unlock sector
  bool unlockSector(String sectorId) {
    if (state.unlockedSectors.contains(sectorId)) return true;
    state = state.copyWith(
      unlockedSectors: [...state.unlockedSectors, sectorId],
      totalSectorsUnlocked: state.totalSectorsUnlocked + 1,
    );
    return true;
  }

  /// Check if sector is unlocked
  bool isSectorUnlocked(String sectorId) {
    return state.unlockedSectors.contains(sectorId);
  }

  /// Set active sector
  void setActiveSector(String sectorId) {
    if (isSectorUnlocked(sectorId)) {
      state = state.copyWith(activeSectorId: sectorId);
    }
  }

  /// Record cargo sold
  void recordCargoSold() {
    state = state.copyWith(cargoSoldCount: state.cargoSoldCount + 1);
  }

  /// Record ad watched
  void recordAdWatched() {
    state = state.copyWith(totalAdsWatched: state.totalAdsWatched + 1);
  }

  /// Record purchase simulated
  void recordPurchaseSimulated() {
    state = state.copyWith(totalPurchasesSimulated: state.totalPurchasesSimulated + 1);
  }

  /// Apply prestige
  void applyPrestige(int earnedStarCores) {
    state = state.applyPrestige(earnedStarCores);
    state = state.copyWith(totalPrestigeCompleted: state.totalPrestigeCompleted + 1);
  }

  /// Complete tutorial
  void completeTutorial() {
    state = state.copyWith(tutorialCompleted: true);
  }

  /// Increment daily rewards claimed
  void incrementDailyRewardsClaimed() {
    state = state.copyWith(dailyRewardsClaimed: state.dailyRewardsClaimed + 1);
  }

  /// Set last daily reward claim timestamp
  void setLastDailyRewardClaim(int timestamp) {
    state = state.copyWith(lastDailyRewardClaim: timestamp);
  }

  /// Increment achievements claimed
  void incrementAchievementsClaimed() {
    state = state.copyWith(achievementsClaimed: state.achievementsClaimed + 1);
  }

  /// Increment cosmetics unlocked
  void incrementCosmeticsUnlocked() {
    state = state.copyWith(cosmeticsUnlocked: state.cosmeticsUnlocked + 1);
  }

  /// Increment missions completed
  void incrementMissionsCompleted() {
    state = state.copyWith(missionsCompleted: state.missionsCompleted + 1);
  }
}
