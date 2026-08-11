/// Core theme constants for Astro Salvage Tycoon
class AppColors {
  AppColors._();

  static const int background = 0xFF050A18;
  static const int surface = 0xFF0B1430;
  static const int primaryCyan = 0xFF22D3EE;
  static const int secondaryOrange = 0xFFF97316;
  static const int successGreen = 0xFF22C55E;
  static const int rarePurple = 0xFFA855F7;
  static const int premiumGold = 0xFFF59E0B;
  static const int textPrimary = 0xFFE5E7EB;
  static const int textSecondary = 0xFF9CA3AF;
  static const int error = 0xFFEF4444;
  static const int warning = 0xFFFBBF24;
}

/// Game balance constants
class GameConstants {
  GameConstants._();

  // Base values
  static const double baseTapPower = 1.0;
  static const double baseDroneProduction = 0.5; // scrap per second per drone
  static const int baseCargoCapacity = 100;
  static const double baseRefineryRate = 1.0;
  static const double baseMarketPrice = 1.0;

  // Upgrade cost growth
  static const double upgradeCostGrowth = 1.5;

  // Offline earnings
  static const int offlineCapSeconds = 4 * 60 * 60; // 4 hours
  static const int vipOfflineCapSeconds = 8 * 60 * 60; // 8 hours

  // Prestige
  static const int prestigeUnlockThreshold = 1000000; // lifetime credits
  static const double starCoreBonus = 0.10; // +10% per star core

  // Research caps
  static const int maxResearchLevel = 50;
  static const double maxCritChance = 0.50; // 50% max crit chance

  // Auto-sell threshold
  static const double autoSellThreshold = 0.95; // 95% cargo capacity

  // Mission refresh seconds
  static const int missionRefreshSeconds = 24 * 60 * 60; // 24 hours

  // Daily reward cycle
  static const int dailyRewardCycleDays = 7;

  // Ad cooldowns (seconds)
  static const int rewardedAdCooldown = 30;
  static const int interstitialAdMinInterval = 180; // 3 minutes

  // Save schema version
  static const int saveSchemaVersion = 1;
}

/// Sector definitions
class SectorData {
  final String id;
  final String name;
  final int unlockCost;
  final double multiplier;
  final String description;

  const SectorData({
    required this.id,
    required this.name,
    required this.unlockCost,
    required this.multiplier,
    required this.description,
  });

  static const List<SectorData> allSectors = [
    SectorData(
      id: 'junk_belt',
      name: 'Junk Belt',
      unlockCost: 0,
      multiplier: 1.0,
      description: 'Basic salvage zone with common debris.',
    ),
    SectorData(
      id: 'asteroid_field',
      name: 'Asteroid Field',
      unlockCost: 5000,
      multiplier: 1.5,
      description: 'Rich asteroid field with valuable materials.',
    ),
    SectorData(
      id: 'moon_scrapyard',
      name: 'Moon Scrapyard',
      unlockCost: 50000,
      multiplier: 2.5,
      description: 'Ancient lunar debris with rare components.',
    ),
    SectorData(
      id: 'mars_orbit',
      name: 'Mars Orbit',
      unlockCost: 500000,
      multiplier: 4.0,
      description: 'High-value Martian orbital wreckage.',
    ),
    SectorData(
      id: 'deep_space',
      name: 'Deep Space Salvage Zone',
      unlockCost: 5000000,
      multiplier: 6.0,
      description: 'Remote deep space anomalies with legendary finds.',
    ),
  ];
}

/// Research definitions
class ResearchData {
  final String id;
  final String name;
  final String description;
  final int baseCost;
  final double costGrowth;
  final ResearchType type;
  final double bonusPerLevel;

  const ResearchData({
    required this.id,
    required this.name,
    required this.description,
    required this.baseCost,
    required this.costGrowth,
    required this.type,
    required this.bonusPerLevel,
  });

  static const List<ResearchData> allResearch = [
    ResearchData(
      id: 'enhanced_magnets',
      name: 'Enhanced Magnets',
      description: '+10% tap power per level',
      baseCost: 1000,
      costGrowth: 1.8,
      type: ResearchType.tapPower,
      bonusPerLevel: 0.10,
    ),
    ResearchData(
      id: 'drone_ai',
      name: 'Drone AI',
      description: '+10% drone production per level',
      baseCost: 1500,
      costGrowth: 1.8,
      type: ResearchType.droneProduction,
      bonusPerLevel: 0.10,
    ),
    ResearchData(
      id: 'cargo_compression',
      name: 'Cargo Compression',
      description: '+10% cargo capacity per level',
      baseCost: 800,
      costGrowth: 1.6,
      type: ResearchType.cargoCapacity,
      bonusPerLevel: 0.10,
    ),
    ResearchData(
      id: 'market_analytics',
      name: 'Market Analytics',
      description: '+10% sale price per level',
      baseCost: 2000,
      costGrowth: 1.8,
      type: ResearchType.marketPrice,
      bonusPerLevel: 0.10,
    ),
    ResearchData(
      id: 'offline_capacitors',
      name: 'Offline Capacitors',
      description: '+10% offline income per level',
      baseCost: 3000,
      costGrowth: 2.0,
      type: ResearchType.offlineIncome,
      bonusPerLevel: 0.10,
    ),
    ResearchData(
      id: 'critical_targeting',
      name: 'Critical Targeting',
      description: '+1% crit chance per level',
      baseCost: 5000,
      costGrowth: 2.5,
      type: ResearchType.critChance,
      bonusPerLevel: 0.01,
    ),
  ];
}

enum ResearchType {
  tapPower,
  droneProduction,
  cargoCapacity,
  marketPrice,
  offlineIncome,
  critChance,
}

/// Upgrade definitions
class UpgradeData {
  final String id;
  final String name;
  final String description;
  final int baseCost;
  final UpgradeType type;
  final double bonusPerLevel;

  const UpgradeData({
    required this.id,
    required this.name,
    required this.description,
    required this.baseCost,
    required this.type,
    required this.bonusPerLevel,
  });

  static const List<UpgradeData> allUpgrades = [
    UpgradeData(
      id: 'tap_magnet',
      name: 'Tap Magnet',
      description: 'Increases scrap per tap',
      baseCost: 50,
      type: UpgradeType.tapPower,
      bonusPerLevel: 0.5,
    ),
    UpgradeData(
      id: 'drone_fleet',
      name: 'Drone Fleet',
      description: 'Adds more drones',
      baseCost: 100,
      type: UpgradeType.droneCount,
      bonusPerLevel: 1.0,
    ),
    UpgradeData(
      id: 'drone_efficiency',
      name: 'Drone Efficiency',
      description: 'Improves drone collection rate',
      baseCost: 150,
      type: UpgradeType.droneEfficiency,
      bonusPerLevel: 0.2,
    ),
    UpgradeData(
      id: 'cargo_bay',
      name: 'Cargo Bay',
      description: 'Expands cargo capacity',
      baseCost: 75,
      type: UpgradeType.cargoCapacity,
      bonusPerLevel: 50,
    ),
    UpgradeData(
      id: 'refinery',
      name: 'Refinery',
      description: 'Better scrap conversion',
      baseCost: 200,
      type: UpgradeType.refineryRate,
      bonusPerLevel: 0.25,
    ),
    UpgradeData(
      id: 'market_price',
      name: 'Market Price',
      description: 'Better selling prices',
      baseCost: 250,
      type: UpgradeType.marketPrice,
      bonusPerLevel: 0.2,
    ),
    UpgradeData(
      id: 'offline_reactor',
      name: 'Offline Reactor',
      description: 'More offline income',
      baseCost: 500,
      type: UpgradeType.offlineMultiplier,
      bonusPerLevel: 0.1,
    ),
    UpgradeData(
      id: 'critical_scanner',
      name: 'Critical Scanner',
      description: 'Higher critical hit chance',
      baseCost: 400,
      type: UpgradeType.critChance,
      bonusPerLevel: 0.02,
    ),
    UpgradeData(
      id: 'auto_sell_manager',
      name: 'Auto-Sell Manager',
      description: 'Unlocks auto-sell at 95% capacity',
      baseCost: 1000,
      type: UpgradeType.autoSell,
      bonusPerLevel: 1.0,
    ),
    UpgradeData(
      id: 'sector_beacon',
      name: 'Sector Beacon',
      description: 'Reduces sector unlock costs',
      baseCost: 2000,
      type: UpgradeType.sectorDiscount,
      bonusPerLevel: 0.1,
    ),
  ];
}

enum UpgradeType {
  tapPower,
  droneCount,
  droneEfficiency,
  cargoCapacity,
  refineryRate,
  marketPrice,
  offlineMultiplier,
  critChance,
  autoSell,
  sectorDiscount,
}

/// Shop products
class ShopProduct {
  final String id;
  final String name;
  final String description;
  final ProductType type;
  final String? entitlementId;
  final int? plasmaAmount;
  final bool isRemoveAds;
  final bool isVip;

  const ShopProduct({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    this.entitlementId,
    this.plasmaAmount,
    this.isRemoveAds = false,
    this.isVip = false,
  });

  static const List<ShopProduct> allProducts = [
    ShopProduct(
      id: 'remove_ads',
      name: 'Remove Ads',
      description: 'Remove all interstitial and banner ads permanently',
      type: ProductType.entitlement,
      entitlementId: 'remove_ads',
      isRemoveAds: true,
    ),
    ShopProduct(
      id: 'vip_pass',
      name: 'VIP Pass',
      description: 'Premium benefits: +25% income, 8h offline cap, no ads',
      type: ProductType.entitlement,
      entitlementId: 'vip',
      isVip: true,
      isRemoveAds: true,
    ),
    ShopProduct(
      id: 'starter_pack',
      name: 'Starter Pack',
      description: '500 Plasma + Exclusive Drone Skin',
      type: ProductType.pack,
      plasmaAmount: 500,
    ),
    ShopProduct(
      id: 'plasma_small',
      name: 'Plasma Small',
      description: '100 Plasma',
      type: ProductType.plasma,
      plasmaAmount: 100,
    ),
    ShopProduct(
      id: 'plasma_medium',
      name: 'Plasma Medium',
      description: '500 Plasma',
      type: ProductType.plasma,
      plasmaAmount: 500,
    ),
    ShopProduct(
      id: 'plasma_large',
      name: 'Plasma Large',
      description: '1200 Plasma + 100 Bonus',
      type: ProductType.plasma,
      plasmaAmount: 1300,
    ),
  ];
}

enum ProductType {
  entitlement,
  plasma,
  pack,
  cosmetic,
}

/// Cosmetic items
class CosmeticData {
  final String id;
  final String name;
  final CosmeticType type;
  final int plasmaCost;
  final String? achievementUnlock;
  final bool isVipExclusive;
  final String description;

  const CosmeticData({
    required this.id,
    required this.name,
    required this.type,
    required this.plasmaCost,
    this.achievementUnlock,
    this.isVipExclusive = false,
    required this.description,
  });

  static const List<CosmeticData> allCosmetics = [
    CosmeticData(
      id: 'drone_skin_classic',
      name: 'Classic Drone',
      type: CosmeticType.droneSkin,
      plasmaCost: 0,
      description: 'Default drone appearance',
    ),
    CosmeticData(
      id: 'drone_skin_gold',
      name: 'Golden Drone',
      type: CosmeticType.droneSkin,
      plasmaCost: 200,
      description: 'Luxurious golden finish',
    ),
    CosmeticData(
      id: 'drone_skin_neon',
      name: 'Neon Drone',
      type: CosmeticType.droneSkin,
      plasmaCost: 150,
      description: 'Glowing neon accents',
    ),
    CosmeticData(
      id: 'theme_dark',
      name: 'Dark Theme',
      type: CosmeticType.background,
      plasmaCost: 0,
      description: 'Default dark space theme',
    ),
    CosmeticData(
      id: 'theme_nebula',
      name: 'Nebula Theme',
      type: CosmeticType.background,
      plasmaCost: 300,
      description: 'Beautiful purple nebula backdrop',
    ),
    CosmeticData(
      id: 'tap_effect_spark',
      name: 'Spark Effect',
      type: CosmeticType.tapEffect,
      plasmaCost: 100,
      description: 'Sparks fly on tap',
    ),
    CosmeticData(
      id: 'vip_drone',
      name: 'VIP Elite Drone',
      type: CosmeticType.droneSkin,
      plasmaCost: 0,
      isVipExclusive: true,
      description: 'Exclusive VIP drone skin',
    ),
  ];
}

enum CosmeticType {
  droneSkin,
  background,
  tapEffect,
  stationTheme,
}

/// Achievement definitions
class AchievementData {
  final String id;
  final String name;
  final String description;
  final AchievementType type;
  final int target;
  final String rewardType;
  final int rewardAmount;

  const AchievementData({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.target,
    required this.rewardType,
    required this.rewardAmount,
  });

  static const List<AchievementData> allAchievements = [
    AchievementData(
      id: 'first_tap',
      name: 'First Contact',
      description: 'Collect your first scrap',
      type: AchievementType.taps,
      target: 1,
      rewardType: 'credits',
      rewardAmount: 50,
    ),
    AchievementData(
      id: 'hundred_taps',
      name: 'Getting Warm',
      description: 'Tap 100 times',
      type: AchievementType.taps,
      target: 100,
      rewardType: 'credits',
      rewardAmount: 200,
    ),
    AchievementData(
      id: 'thousand_taps',
      name: 'Tap Master',
      description: 'Tap 1000 times',
      type: AchievementType.taps,
      target: 1000,
      rewardType: 'plasma',
      rewardAmount: 10,
    ),
    AchievementData(
      id: 'scrap_collector',
      name: 'Scrap Collector',
      description: 'Collect 10,000 total scrap',
      type: AchievementType.scrapCollected,
      target: 10000,
      rewardType: 'credits',
      rewardAmount: 500,
    ),
    AchievementData(
      id: 'credit_earner',
      name: 'Credit Earner',
      description: 'Earn 50,000 total credits',
      type: AchievementType.creditsEarned,
      target: 50000,
      rewardType: 'plasma',
      rewardAmount: 25,
    ),
    AchievementData(
      id: 'first_upgrade',
      name: 'First Upgrade',
      description: 'Purchase your first upgrade',
      type: AchievementType.upgradesPurchased,
      target: 1,
      rewardType: 'credits',
      rewardAmount: 100,
    ),
    AchievementData(
      id: 'upgrade_master',
      name: 'Upgrade Master',
      description: 'Purchase 50 upgrades',
      type: AchievementType.upgradesPurchased,
      target: 50,
      rewardType: 'plasma',
      rewardAmount: 50,
    ),
    AchievementData(
      id: 'drone_owner',
      name: 'Drone Owner',
      description: 'Own 10 drones',
      type: AchievementType.dronesOwned,
      target: 10,
      rewardType: 'credits',
      rewardAmount: 300,
    ),
    AchievementData(
      id: 'sector_explorer',
      name: 'Sector Explorer',
      description: 'Unlock all sectors',
      type: AchievementType.sectorsUnlocked,
      target: 5,
      rewardType: 'plasma',
      rewardAmount: 100,
    ),
    AchievementData(
      id: 'prestige_pioneer',
      name: 'Prestige Pioneer',
      description: 'Complete your first prestige',
      type: AchievementType.prestigeCompleted,
      target: 1,
      rewardType: 'plasma',
      rewardAmount: 200,
    ),
    AchievementData(
      id: 'ad_watcher',
      name: 'Ad Supporter',
      description: 'Watch 10 rewarded ads',
      type: AchievementType.adsWatched,
      target: 10,
      rewardType: 'plasma',
      rewardAmount: 50,
    ),
    AchievementData(
      id: 'daily_dedication',
      name: 'Daily Dedication',
      description: 'Claim 7 daily rewards',
      type: AchievementType.dailyRewardsClaimed,
      target: 7,
      rewardType: 'plasma',
      rewardAmount: 100,
    ),
  ];
}

enum AchievementType {
  taps,
  scrapCollected,
  creditsEarned,
  upgradesPurchased,
  dronesOwned,
  sectorsUnlocked,
  researchCompleted,
  prestigeCompleted,
  adsWatched,
  purchasesSimulated,
  cosmeticsUnlocked,
  dailyRewardsClaimed,
}

/// Daily reward definitions
class DailyRewardData {
  final int day;
  final String rewardType;
  final int rewardAmount;
  final String description;

  const DailyRewardData({
    required this.day,
    required this.rewardType,
    required this.rewardAmount,
    required this.description,
  });

  static const List<DailyRewardData> rewards = [
    DailyRewardData(
      day: 1,
      rewardType: 'credits',
      rewardAmount: 500,
      description: '500 Credits',
    ),
    DailyRewardData(
      day: 2,
      rewardType: 'scrap',
      rewardAmount: 200,
      description: '200 Scrap',
    ),
    DailyRewardData(
      day: 3,
      rewardType: 'plasma',
      rewardAmount: 25,
      description: '25 Plasma',
    ),
    DailyRewardData(
      day: 4,
      rewardType: 'crate',
      rewardAmount: 1,
      description: 'Free Crate',
    ),
    DailyRewardData(
      day: 5,
      rewardType: 'boost',
      rewardAmount: 30,
      description: '30min Income Boost',
    ),
    DailyRewardData(
      day: 6,
      rewardType: 'plasma',
      rewardAmount: 50,
      description: '50 Plasma',
    ),
    DailyRewardData(
      day: 7,
      rewardType: 'credits',
      rewardAmount: 5000,
      description: '5,000 Credits + Special Reward',
    ),
  ];
}

/// Mission pool definitions
class MissionData {
  final String id;
  final String name;
  final String description;
  final MissionType type;
  final int target;
  final String rewardType;
  final int rewardAmount;
  final int durationSeconds;

  const MissionData({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.target,
    required this.rewardType,
    required this.rewardAmount,
    required this.durationSeconds,
  });

  static const List<MissionData> missionPool = [
    MissionData(
      id: 'collect_scrap_100',
      name: 'Scrap Collection',
      description: 'Collect 100 scrap',
      type: MissionType.collectScrap,
      target: 100,
      rewardType: 'credits',
      rewardAmount: 200,
      durationSeconds: 24 * 60 * 60,
    ),
    MissionData(
      id: 'earn_credits_500',
      name: 'Credit Hunter',
      description: 'Earn 500 credits',
      type: MissionType.earnCredits,
      target: 500,
      rewardType: 'credits',
      rewardAmount: 300,
      durationSeconds: 24 * 60 * 60,
    ),
    MissionData(
      id: 'buy_upgrade_3',
      name: 'Upgrade Buyer',
      description: 'Buy 3 upgrades',
      type: MissionType.buyUpgrades,
      target: 3,
      rewardType: 'plasma',
      rewardAmount: 10,
      durationSeconds: 24 * 60 * 60,
    ),
    MissionData(
      id: 'sell_cargo_5',
      name: 'Cargo Seller',
      description: 'Sell cargo 5 times',
      type: MissionType.sellCargo,
      target: 5,
      rewardType: 'credits',
      rewardAmount: 400,
      durationSeconds: 24 * 60 * 60,
    ),
    MissionData(
      id: 'watch_ad_2',
      name: 'Ad Supporter',
      description: 'Watch 2 rewarded ads',
      type: MissionType.watchAds,
      target: 2,
      rewardType: 'plasma',
      rewardAmount: 25,
      durationSeconds: 24 * 60 * 60,
    ),
    MissionData(
      id: 'income_target',
      name: 'Income Goal',
      description: 'Reach 100 credits/second income',
      type: MissionType.reachIncome,
      target: 100,
      rewardType: 'credits',
      rewardAmount: 500,
      durationSeconds: 24 * 60 * 60,
    ),
  ];
}

enum MissionType {
  collectScrap,
  earnCredits,
  buyUpgrades,
  sellCargo,
  watchAds,
  reachIncome,
  claimOffline,
}

/// Crate reward table
class CrateReward {
  final String rewardType;
  final int minAmount;
  final int maxAmount;
  final double weight;

  const CrateReward({
    required this.rewardType,
    required this.minAmount,
    required this.maxAmount,
    required this.weight,
  });

  static const List<CrateReward> standardRewards = [
    CrateReward(rewardType: 'credits', minAmount: 100, maxAmount: 500, weight: 40),
    CrateReward(rewardType: 'scrap', minAmount: 50, maxAmount: 200, weight: 30),
    CrateReward(rewardType: 'plasma', minAmount: 5, maxAmount: 15, weight: 15),
    CrateReward(rewardType: 'boost', minAmount: 5, maxAmount: 15, weight: 10),
    CrateReward(rewardType: 'cosmetic_fragment', minAmount: 1, maxAmount: 3, weight: 5),
  ];
}
