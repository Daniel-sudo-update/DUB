import 'dart:math';
import '../../../core/constants/game_constants.dart';
import '../../../core/utils/helpers.dart';
import '../domain/game_state.dart';

/// Pure calculator functions for game math - no dependencies on Flutter/Riverpod
class GameCalculators {
  GameCalculators._();

  /// Calculate upgrade cost with exponential growth
  static int calculateUpgradeCost(int baseCost, int currentLevel) {
    final cost = baseCost * pow(GameConstants.upgradeCostGrowth, currentLevel);
    return SafeMath.clampInt(cost.toInt(), min: 0);
  }

  /// Calculate research cost
  static int calculateResearchCost(int baseCost, double costGrowth, int currentLevel) {
    final cost = baseCost * pow(costGrowth, currentLevel);
    return SafeMath.clampInt(cost.toInt(), min: 0);
  }

  /// Calculate tap power based on upgrades, research, prestige, and sector
  static double calculateTapPower({
    required GameState state,
    required SectorData activeSector,
    bool hasRemoveAds = false,
    bool hasVip = false,
    double activeBoostMultiplier = 1.0,
  }) {
    // Base tap power
    double power = GameConstants.baseTapPower;

    // Tap Magnet upgrade bonus
    final tapMagnetLevel = state.upgrades['tap_magnet'] ?? 0;
    final tapMagnetUpgrade = UpgradeData.allUpgrades.firstWhere(
      (u) => u.id == 'tap_magnet',
      orElse: () => const UpgradeData(id: '', name: '', description: '', baseCost: 0, type: UpgradeType.tapPower, bonusPerLevel: 0),
    );
    power += tapMagnetLevel * tapMagnetUpgrade.bonusPerLevel;

    // Enhanced Magnets research bonus
    final enhancedMagnetsLevel = state.research['enhanced_magnets'] ?? 0;
    final enhancedMagnetsResearch = ResearchData.allResearch.firstWhere(
      (r) => r.id == 'enhanced_magnets',
      orElse: () => const ResearchData(id: '', name: '', description: '', baseCost: 0, costGrowth: 0, type: ResearchType.tapPower, bonusPerLevel: 0),
    );
    power *= (1 + enhancedMagnetsLevel * enhancedMagnetsResearch.bonusPerLevel);

    // Star Core prestige bonus
    power *= (1 + state.starCores * GameConstants.starCoreBonus);

    // Sector multiplier
    power *= activeSector.multiplier;

    // VIP bonus
    if (hasVip) {
      power *= 1.25;
    }

    // Remove Ads bonus (+5% income)
    if (hasRemoveAds && !hasVip) {
      power *= 1.05;
    }

    // Active boost
    power *= activeBoostMultiplier;

    // Global config multiplier
    power *= AppConfig.globalIncomeMultiplier;

    return SafeMath.clamp(power, min: GameConstants.baseTapPower);
  }

  /// Calculate drone production per second
  static double calculateDroneProductionPerSecond({
    required GameState state,
    required SectorData activeSector,
    bool hasRemoveAds = false,
    bool hasVip = false,
    double activeBoostMultiplier = 1.0,
  }) {
    // Base drone count from upgrades
    final droneFleetLevel = state.upgrades['drone_fleet'] ?? 0;
    final droneFleetUpgrade = UpgradeData.allUpgrades.firstWhere(
      (u) => u.id == 'drone_fleet',
      orElse: () => const UpgradeData(id: '', name: '', description: '', baseCost: 0, type: UpgradeType.droneCount, bonusPerLevel: 0),
    );
    double droneCount = droneFleetLevel * droneFleetUpgrade.bonusPerLevel;

    // Base production per drone
    double production = droneCount * GameConstants.baseDroneProduction;

    // Drone Efficiency upgrade
    final droneEfficiencyLevel = state.upgrades['drone_efficiency'] ?? 0;
    final droneEfficiencyUpgrade = UpgradeData.allUpgrades.firstWhere(
      (u) => u.id == 'drone_efficiency',
      orElse: () => const UpgradeData(id: '', name: '', description: '', baseCost: 0, type: UpgradeType.droneEfficiency, bonusPerLevel: 0),
    );
    production *= (1 + droneEfficiencyLevel * droneEfficiencyUpgrade.bonusPerLevel);

    // Drone AI research
    final droneAiLevel = state.research['drone_ai'] ?? 0;
    final droneAiResearch = ResearchData.allResearch.firstWhere(
      (r) => r.id == 'drone_ai',
      orElse: () => const ResearchData(id: '', name: '', description: '', baseCost: 0, costGrowth: 0, type: ResearchType.droneProduction, bonusPerLevel: 0),
    );
    production *= (1 + droneAiLevel * droneAiResearch.bonusPerLevel);

    // Star Core prestige bonus
    production *= (1 + state.starCores * GameConstants.starCoreBonus);

    // Sector multiplier
    production *= activeSector.multiplier;

    // VIP bonus
    if (hasVip) {
      production *= 1.25;
    }

    // Remove Ads bonus
    if (hasRemoveAds && !hasVip) {
      production *= 1.05;
    }

    // Active boost
    production *= activeBoostMultiplier;

    // Global config multiplier
    production *= AppConfig.globalIncomeMultiplier;

    return SafeMath.clamp(production, min: 0);
  }

  /// Calculate cargo capacity
  static int calculateCargoCapacity({
    required GameState state,
  }) {
    int capacity = GameConstants.baseCargoCapacity;

    // Cargo Bay upgrade
    final cargoBayLevel = state.upgrades['cargo_bay'] ?? 0;
    final cargoBayUpgrade = UpgradeData.allUpgrades.firstWhere(
      (u) => u.id == 'cargo_bay',
      orElse: () => const UpgradeData(id: '', name: '', description: '', baseCost: 0, type: UpgradeType.cargoCapacity, bonusPerLevel: 0),
    );
    capacity += (cargoBayLevel * cargoBayUpgrade.bonusPerLevel).toInt();

    // Cargo Compression research
    final cargoCompressionLevel = state.research['cargo_compression'] ?? 0;
    final cargoCompressionResearch = ResearchData.allResearch.firstWhere(
      (r) => r.id == 'cargo_compression',
      orElse: () => const ResearchData(id: '', name: '', description: '', baseCost: 0, costGrowth: 0, type: ResearchType.cargoCapacity, bonusPerLevel: 0),
    );
    capacity = (capacity * (1 + cargoCompressionLevel * cargoCompressionResearch.bonusPerLevel)).toInt();

    return SafeMath.clampInt(capacity, min: GameConstants.baseCargoCapacity);
  }

  /// Calculate refinery rate
  static double calculateRefineryRate({
    required GameState state,
  }) {
    double rate = GameConstants.baseRefineryRate;

    // Refinery upgrade
    final refineryLevel = state.upgrades['refinery'] ?? 0;
    final refineryUpgrade = UpgradeData.allUpgrades.firstWhere(
      (u) => u.id == 'refinery',
      orElse: () => const UpgradeData(id: '', name: '', description: '', baseCost: 0, type: UpgradeType.refineryRate, bonusPerLevel: 0),
    );
    rate += refineryLevel * refineryUpgrade.bonusPerLevel;

    return SafeMath.clamp(rate, min: GameConstants.baseRefineryRate);
  }

  /// Calculate market price multiplier
  static double calculateMarketPriceMultiplier({
    required GameState state,
  }) {
    double multiplier = GameConstants.baseMarketPrice;

    // Market Price upgrade
    final marketPriceLevel = state.upgrades['market_price'] ?? 0;
    final marketPriceUpgrade = UpgradeData.allUpgrades.firstWhere(
      (u) => u.id == 'market_price',
      orElse: () => const UpgradeData(id: '', name: '', description: '', baseCost: 0, type: UpgradeType.marketPrice, bonusPerLevel: 0),
    );
    multiplier += marketPriceLevel * marketPriceUpgrade.bonusPerLevel;

    // Market Analytics research
    final marketAnalyticsLevel = state.research['market_analytics'] ?? 0;
    final marketAnalyticsResearch = ResearchData.allResearch.firstWhere(
      (r) => r.id == 'market_analytics',
      orElse: () => const ResearchData(id: '', name: '', description: '', baseCost: 0, costGrowth: 0, type: ResearchType.marketPrice, bonusPerLevel: 0),
    );
    multiplier *= (1 + marketAnalyticsLevel * marketAnalyticsResearch.bonusPerLevel);

    return SafeMath.clamp(multiplier, min: GameConstants.baseMarketPrice);
  }

  /// Calculate credits from selling scrap
  static int calculateSaleCredits({
    required GameState state,
    required double scrapAmount,
  }) {
    final refineryRate = calculateRefineryRate(state: state);
    final marketMultiplier = calculateMarketPriceMultiplier(state: state);
    
    final credits = scrapAmount * refineryRate * marketMultiplier;
    return SafeMath.clampInt(credits.toInt(), min: 0);
  }

  /// Calculate critical hit chance
  static double calculateCritChance({
    required GameState state,
  }) {
    double critChance = 0.0;

    // Critical Scanner upgrade
    final criticalScannerLevel = state.upgrades['critical_scanner'] ?? 0;
    final criticalScannerUpgrade = UpgradeData.allUpgrades.firstWhere(
      (u) => u.id == 'critical_scanner',
      orElse: () => const UpgradeData(id: '', name: '', description: '', baseCost: 0, type: UpgradeType.critChance, bonusPerLevel: 0),
    );
    critChance += criticalScannerLevel * criticalScannerUpgrade.bonusPerLevel;

    // Critical Targeting research
    final criticalTargetingLevel = state.research['critical_targeting'] ?? 0;
    final criticalTargetingResearch = ResearchData.allResearch.firstWhere(
      (r) => r.id == 'critical_targeting',
      orElse: () => const ResearchData(id: '', name: '', description: '', baseCost: 0, costGrowth: 0, type: ResearchType.critChance, bonusPerLevel: 0),
    );
    critChance += criticalTargetingLevel * criticalTargetingResearch.bonusPerLevel;

    // Cap at max
    return SafeMath.clamp(critChance, min: 0, max: GameConstants.maxCritChance);
  }

  /// Check if a tap is a critical hit
  static bool isCriticalHit({
    required GameState state,
    required Random random,
  }) {
    final critChance = calculateCritChance(state: state);
    return random.nextDouble() < critChance;
  }

  /// Calculate star cores earned from prestige
  static int calculateStarCoresEarned(int lifetimeCredits) {
    if (lifetimeCredits < GameConstants.prestigeUnlockThreshold) {
      return 0;
    }
    final cores = sqrt(lifetimeCredits / GameConstants.prestigeUnlockThreshold).floor();
    return SafeMath.clampInt(cores, min: 0);
  }

  /// Calculate offline earnings
  static Map<String, dynamic> calculateOfflineEarnings({
    required GameState state,
    required int lastSeenTimestamp,
    required SectorData activeSector,
    bool hasRemoveAds = false,
    bool hasVip = false,
  }) {
    final now = TimeUtils.getUtcTimestamp();
    final secondsAway = now - lastSeenTimestamp;
    
    if (secondsAway <= 0) {
      return {
        'secondsAway': 0,
        'scrapEarned': 0,
        'creditsEarned': 0,
        'capped': false,
      };
    }

    // Calculate cap based on VIP status
    final capSeconds = hasVip 
        ? GameConstants.vipOfflineCapSeconds 
        : GameConstants.offlineCapSeconds;
    
    final effectiveSeconds = secondsAway > capSeconds ? capSeconds : secondsAway;

    // Calculate production rate
    final productionPerSecond = calculateDroneProductionPerSecond(
      state: state,
      activeSector: activeSector,
      hasRemoveAds: hasRemoveAds,
      hasVip: hasVip,
    );

    // Offline Capacitors research bonus
    final offlineCapacitorsLevel = state.research['offline_capacitors'] ?? 0;
    final offlineCapacitorsResearch = ResearchData.allResearch.firstWhere(
      (r) => r.id == 'offline_capacitors',
      orElse: () => const ResearchData(id: '', name: '', description: '', baseCost: 0, costGrowth: 0, type: ResearchType.offlineIncome, bonusPerLevel: 0),
    );
    final offlineMultiplier = 1 + (offlineCapacitorsLevel * offlineCapacitorsResearch.bonusPerLevel);

    // Offline Reactor upgrade bonus
    final offlineReactorLevel = state.upgrades['offline_reactor'] ?? 0;
    final offlineReactorUpgrade = UpgradeData.allUpgrades.firstWhere(
      (u) => u.id == 'offline_reactor',
      orElse: () => const UpgradeData(id: '', name: '', description: '', baseCost: 0, type: UpgradeType.offlineMultiplier, bonusPerLevel: 0),
    );
    final offlineUpgradeMultiplier = 1 + (offlineReactorLevel * offlineReactorUpgrade.bonusPerLevel);

    // Total scrap earned
    final scrapEarned = productionPerSecond * effectiveSeconds * offlineMultiplier * offlineUpgradeMultiplier;

    // Convert to credits (assuming auto-sell during offline)
    final creditsEarned = calculateSaleCredits(state: state, scrapAmount: scrapEarned);

    return {
      'secondsAway': secondsAway,
      'effectiveSeconds': effectiveSeconds,
      'scrapEarned': scrapEarned,
      'creditsEarned': creditsEarned,
      'capped': secondsAway > capSeconds,
    };
  }

  /// Check if auto-sell is unlocked
  static bool hasAutoSell(GameState state) {
    final autoSellLevel = state.upgrades['auto_sell_manager'] ?? 0;
    return autoSellLevel >= 1;
  }

  /// Calculate sector discount based on Sector Beacon upgrade
  static double calculateSectorDiscount(GameState state) {
    final sectorBeaconLevel = state.upgrades['sector_beacon'] ?? 0;
    final sectorBeaconUpgrade = UpgradeData.allUpgrades.firstWhere(
      (u) => u.id == 'sector_beacon',
      orElse: () => const UpgradeData(id: '', name: '', description: '', baseCost: 0, type: UpgradeType.sectorDiscount, bonusPerLevel: 0),
    );
    return SafeMath.clamp(sectorBeaconLevel * sectorBeaconUpgrade.bonusPerLevel, min: 0, max: 0.9);
  }

  /// Calculate discounted sector unlock cost
  static int calculateSectorUnlockCost(SectorData sector, GameState state) {
    final discount = calculateSectorDiscount(state);
    final discountedCost = sector.unlockCost * (1 - discount);
    return SafeMath.clampInt(discountedCost.toInt(), min: 0);
  }
}

/// Placeholder for AppConfig (will be imported from config)
class AppConfig {
  static const double globalIncomeMultiplier = 1.0;
}
