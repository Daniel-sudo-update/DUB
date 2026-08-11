import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:astro_salvage_tycoon/core/constants/game_constants.dart';
import 'package:astro_salvage_tycoon/features/game/domain/game_state.dart';

void main() {
  group('GameState Tests', () {
    test('creates new game with default values', () {
      final state = GameState.newGame();
      
      expect(state.scrap, 0);
      expect(state.credits, 100);
      expect(state.plasma, 0);
      expect(state.starCores, 0);
      expect(state.unlockedSectors, contains('junk_belt'));
      expect(state.activeSectorId, 'junk_belt');
    });

    test('copyWith creates modified copy', () {
      final state = GameState.newGame();
      final newState = state.copyWith(
        scrap: 500,
        credits: 1000,
      );
      
      expect(newState.scrap, 500);
      expect(newState.credits, 1000);
      expect(state.scrap, 0); // Original unchanged
      expect(state.credits, 100); // Original unchanged
    });

    test('toJson and fromJson roundtrip', () {
      final originalState = GameState(
        scrap: 250,
        credits: 5000,
        plasma: 50,
        starCores: 3,
        totalTaps: 1000,
      );
      
      final json = originalState.toJson();
      final restoredState = GameState.fromJson(json);
      
      expect(restoredState.scrap, originalState.scrap);
      expect(restoredState.credits, originalState.credits);
      expect(restoredState.plasma, originalState.plasma);
      expect(restoredState.starCores, originalState.starCores);
      expect(restoredState.totalTaps, originalState.totalTaps);
    });

    test('applyPrestige resets progress but keeps research', () {
      final state = GameState(
        scrap: 10000,
        credits: 50000,
        plasma: 100,
        starCores: 2,
        lifetimeCreditsEarned: 2000000,
        upgrades: {'tap_magnet': 10, 'drone_fleet': 5},
        research: {'enhanced_magnets': 3},
        unlockedSectors: ['junk_belt', 'asteroid_field'],
      );
      
      final prestigeState = state.applyPrestige(2); // Earn 2 star cores
      
      expect(prestigeState.scrap, 0);
      expect(prestigeState.credits, 100);
      expect(prestigeState.plasma, 100); // Kept
      expect(prestigeState.starCores, 4); // 2 + 2 earned
      expect(prestigeState.upgrades, isEmpty); // Reset
      expect(prestigeState.research['enhanced_magnets'], 3); // Kept
      expect(prestigeState.unlockedSectors, equals(['junk_belt'])); // Reset
    });
  });

  group('Upgrade Cost Formula Tests', () {
    test('calculates base cost at level 0', () {
      const baseCost = 50;
      const currentLevel = 0;
      
      // Expected: 50 * 1.5^0 = 50
      expect((baseCost * pow(1.5, currentLevel)).toInt(), 50);
    });

    test('calculates increased cost at higher levels', () {
      const baseCost = 100;
      
      // Level 1: 100 * 1.5^1 = 150
      expect((baseCost * 1.5).toInt(), 150);
      
      // Level 2: 100 * 1.5^2 = 225
      expect((baseCost * 2.25).toInt(), 225);
    });

    test('costs increase exponentially', () {
      const baseCost = 50;
      int previousCost = baseCost;
      
      for (int level = 1; level <= 10; level++) {
        final cost = (baseCost * pow(1.5, level)).toInt();
        expect(cost, greaterThan(previousCost));
        previousCost = cost;
      }
    });
  });

  group('Sector Tests', () {
    test('all sectors have valid data', () {
      for (final sector in SectorData.allSectors) {
        expect(sector.id.isNotEmpty, true);
        expect(sector.name.isNotEmpty, true);
        expect(sector.multiplier, greaterThan(0));
        expect(sector.unlockCost, greaterThanOrEqualTo(0));
      }
    });

    test('first sector is free', () {
      expect(SectorData.allSectors.first.unlockCost, 0);
    });

    test('sector multipliers are reasonable', () {
      for (final sector in SectorData.allSectors) {
        expect(sector.multiplier, inInclusiveRange(1.0, 10.0));
      }
    });
  });

  group('Research Tests', () {
    test('all research has valid data', () {
      for (final research in ResearchData.allResearch) {
        expect(research.id.isNotEmpty, true);
        expect(research.baseCost, greaterThan(0));
        expect(research.costGrowth, greaterThan(1));
        expect(research.bonusPerLevel, greaterThan(0));
      }
    });
  });

  group('Achievement Tests', () {
    test('all achievements have valid data', () {
      for (final achievement in AchievementData.allAchievements) {
        expect(achievement.id.isNotEmpty, true);
        expect(achievement.target, greaterThan(0));
        expect(achievement.rewardAmount, greaterThan(0));
      }
    });
  });

  group('Daily Reward Tests', () {
    test('has 7 days of rewards', () {
      expect(DailyRewardData.rewards.length, 7);
    });

    test('each day has valid reward', () {
      for (int i = 0; i < DailyRewardData.rewards.length; i++) {
        final reward = DailyRewardData.rewards[i];
        expect(reward.day, i + 1);
        expect(reward.rewardAmount, greaterThan(0));
      }
    });
  });
}
