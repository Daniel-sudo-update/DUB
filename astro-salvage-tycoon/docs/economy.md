# Economy & Balance Documentation

## Overview
This document details the mathematical formulas, balance values, and progression curves for Astro Salvage Tycoon's economy.

## Core Formulas

### 1. Upgrade Cost Formula
```
cost = base_cost * (cost_growth ^ current_level)
```

Where:
- `base_cost`: Initial cost at level 0
- `cost_growth`: 1.5 (constant for all upgrades)
- `current_level`: Current upgrade level (0, 1, 2, ...)

**Example Calculations:**
| Level | Tap Magnet (base: 50) | Drone Fleet (base: 100) |
|-------|----------------------|------------------------|
| 0 → 1 | 50 credits           | 100 credits            |
| 1 → 2 | 75 credits           | 150 credits            |
| 2 → 3 | 113 credits          | 225 credits            |
| 5 → 6 | 380 credits          | 759 credits            |
| 10 → 11| 2,855 credits        | 5,710 credits          |

### 2. Research Cost Formula
```
cost = base_cost * (cost_growth ^ current_level)
```

Where cost_growth varies by research type (1.6 to 2.5).

### 3. Tap Power Formula
```
tap_power = base_tap_power 
          * (1 + tap_magnet_bonus) 
          * (1 + enhanced_magnets_research) 
          * (1 + star_core_bonus) 
          * sector_multiplier 
          * entitlement_multiplier 
          * boost_multiplier
```

**Breakdown:**
- `base_tap_power`: 1.0
- `tap_magnet_bonus`: upgrade_level * 0.5
- `enhanced_magnets_research`: research_level * 0.10
- `star_core_bonus`: star_cores * 0.10
- `sector_multiplier`: 1.0 to 6.0 (based on sector)
- `entitlement_multiplier`: 1.05 (Remove Ads) or 1.25 (VIP)
- `boost_multiplier`: 2.0 (when active boost is running)

**Example Calculation:**
```
Player has:
- Tap Magnet level 10
- Enhanced Magnets research level 5
- 3 Star Cores
- Asteroid Field sector (1.5x)
- VIP status (1.25x)

tap_power = 1.0 
          * (1 + 10*0.5) 
          * (1 + 5*0.10) 
          * (1 + 3*0.10) 
          * 1.5 
          * 1.25
          = 1.0 * 6.0 * 1.5 * 1.3 * 1.5 * 1.25
          = 21.94 scrap per tap
```

### 4. Drone Production Formula
```
production_per_second = drone_count 
                      * base_drone_production 
                      * (1 + drone_efficiency_bonus) 
                      * (1 + drone_ai_research) 
                      * (1 + star_core_bonus) 
                      * sector_multiplier 
                      * entitlement_multiplier 
                      * boost_multiplier
```

**Breakdown:**
- `drone_count`: drone_fleet_level * 1.0
- `base_drone_production`: 0.5 scrap/second
- `drone_efficiency_bonus`: upgrade_level * 0.2
- `drone_ai_research`: research_level * 0.10
- Other multipliers same as tap power

### 5. Cargo Capacity Formula
```
capacity = base_capacity 
         + (cargo_bay_level * cargo_bay_bonus)
         * (1 + cargo_compression_research)
```

**Values:**
- `base_capacity`: 100
- `cargo_bay_bonus`: 50 per level
- `cargo_compression_research`: research_level * 0.10

### 6. Sale Credits Formula
```
credits = scrap_amount * refinery_rate * market_multiplier
```

**Breakdown:**
- `refinery_rate`: 1.0 + (refinery_level * 0.25)
- `market_multiplier`: 1.0 + (market_price_level * 0.2) * (1 + market_analytics_research * 0.10)

### 7. Critical Hit Formula
```
crit_chance = min(crit_scanner_bonus + crit_targeting_research, max_crit_cap)
crit_damage = 2.0x (always double)
```

**Values:**
- `crit_scanner_bonus`: upgrade_level * 0.02
- `crit_targeting_research`: research_level * 0.01
- `max_crit_cap`: 0.50 (50%)

### 8. Prestige Star Cores Formula
```
star_cores_earned = floor(sqrt(lifetime_credits / 1,000,000))
```

**Examples:**
| Lifetime Credits | Star Cores Earned |
|-----------------|-------------------|
| 1,000,000       | 1                 |
| 4,000,000       | 2                 |
| 9,000,000       | 3                 |
| 16,000,000      | 4                 |
| 100,000,000     | 10                |

### 9. Offline Earnings Formula
```
seconds_away = current_time - last_seen_timestamp
effective_seconds = min(seconds_away, offline_cap)

offline_multiplier = 1 + (offline_capacitors_research * 0.10)
offline_upgrade_bonus = 1 + (offline_reactor_level * 0.10)

scrap_earned = production_per_second 
             * effective_seconds 
             * offline_multiplier 
             * offline_upgrade_bonus

credits_earned = scrap_earned * refinery_rate * market_multiplier
```

**Offline Caps:**
- Default: 4 hours (14,400 seconds)
- VIP: 8 hours (28,800 seconds)

## Progression Curves

### Early Game (First Session - 30 minutes)
**Expected State:**
- Scrap: 500-2,000
- Credits: 500-2,000
- Upgrades: 3-5 total levels
- Drones: 2-5
- Cargo Capacity: 200-400
- Income: 5-20 scrap/second

**Time Milestones:**
- First tap: Immediate
- First upgrade purchase: ~30 seconds
- First drone: ~2 minutes
- First sector unlock (Asteroid Field): ~5 minutes
- Tutorial complete: ~3 minutes

### Mid Game (Days 2-7)
**Expected State:**
- Scrap: 10,000-100,000
- Credits: 50,000-500,000
- Upgrades: 20-50 total levels
- Drones: 10-25
- Sectors: 2-4 unlocked
- Research: Started investing
- Income: 100-1,000 scrap/second

### Late Game (Weeks 2-4)
**Expected State:**
- Credits: 1,000,000+ lifetime
- All sectors unlocked
- Research: 10-30 levels each
- First prestige completed
- Star Cores: 1-5
- Income: 1,000-10,000 scrap/second

### End Game (Month 1+)
**Expected State:**
- Multiple prestiges
- Star Cores: 10-50+
- Maxed or near-maxed research
- Cosmetic collection focus
- Income: 10,000-100,000+ scrap/second

## Sector Progression

| Sector | Unlock Cost | Multiplier | Expected Time to Unlock |
|--------|-------------|------------|------------------------|
| Junk Belt | Free | 1.0x | Start |
| Asteroid Field | 5,000 credits | 1.5x | 5-10 minutes |
| Moon Scrapyard | 50,000 credits | 2.5x | 1-2 hours |
| Mars Orbit | 500,000 credits | 4.0x | 1-2 days |
| Deep Space | 5,000,000 credits | 6.0x | 1-2 weeks |

## Balance Constants

All constants defined in `lib/core/constants/game_constants.dart`:

```dart
// Base values
static const double baseTapPower = 1.0;
static const double baseDroneProduction = 0.5;
static const int baseCargoCapacity = 100;
static const double baseRefineryRate = 1.0;
static const double baseMarketPrice = 1.0;

// Growth rates
static const double upgradeCostGrowth = 1.5;

// Caps and limits
static const int offlineCapSeconds = 4 * 60 * 60; // 4 hours
static const int vipOfflineCapSeconds = 8 * 60 * 60; // 8 hours
static const int prestigeUnlockThreshold = 1000000;
static const double starCoreBonus = 0.10; // +10% per core
static const int maxResearchLevel = 50;
static const double maxCritChance = 0.50; // 50%

// Auto-sell
static const double autoSellThreshold = 0.95; // 95% capacity

// Ad cooldowns
static const int rewardedAdCooldown = 30; // seconds
static const int interstitialAdMinInterval = 180; // 3 minutes
```

## Daily Reward Values

| Day | Reward Type | Amount | Approximate Value |
|-----|-------------|--------|-------------------|
| 1 | Credits | 500 | Early game boost |
| 2 | Scrap | 200 | ~10 seconds mid-game income |
| 3 | Plasma | 25 | Premium currency |
| 4 | Free Crate | 1 | Random reward |
| 5 | Income Boost | 30 min | 2x multiplier |
| 6 | Plasma | 50 | Premium currency |
| 7 | Credits | 5,000 | Significant boost |

## Achievement Rewards

| Achievement | Target | Reward Type | Reward Amount |
|-------------|--------|-------------|---------------|
| First Tap | 1 | Credits | 50 |
| Hundred Taps | 100 | Credits | 200 |
| Thousand Taps | 1,000 | Plasma | 10 |
| Scrap Collector | 10,000 scrap | Credits | 500 |
| Credit Earner | 50,000 credits | Plasma | 25 |
| First Upgrade | 1 | Credits | 100 |
| Upgrade Master | 50 | Plasma | 50 |
| Drone Owner | 10 drones | Credits | 300 |
| Sector Explorer | 5 sectors | Plasma | 100 |
| Prestige Pioneer | 1 prestige | Plasma | 200 |

## Economy Tuning Guidelines

### If Players Progress Too Fast:
1. Increase upgrade costs by 10-20%
2. Reduce base production values
3. Increase sector unlock costs
4. Reduce research bonus percentages

### If Players Progress Too Slow:
1. Decrease upgrade costs by 10-20%
2. Increase base production values
3. Reduce sector unlock costs
4. Add more generous daily rewards

### Key Metrics to Monitor:
- Time to first upgrade (target: 30-60 seconds)
- Time to first prestige (target: 3-7 days)
- Average session length (target: 5-15 minutes)
- Daily retention rate (target: 40%+ Day 1)
- Average revenue per user (if monetized)

## Inflation Control

To prevent economy breaking:

1. **Exponential Cost Growth**: 1.5x per upgrade level
2. **Sector Diminishing Returns**: Each sector costs 10x previous
3. **Prestige Reset**: Forces players to lose progress for percentage bonuses
4. **Research Caps**: Maximum 50 levels per research
5. **Crit Chance Cap**: Maximum 50% critical hit rate

## Testing Economy Balance

### Quick Test Commands (Debug Panel):
```
add_credits 10000
add_scrap 5000
unlock_all_sectors
complete_missions
```

### Balance Test Scenarios:

**Scenario 1: New Player**
```
Start fresh save
Play for 30 minutes
Expected: Can afford 3-5 upgrades, unlock first sector
```

**Scenario 2: Returning Player**
```
Load save after 24 hours
Check offline earnings
Expected: 1-4 hours of earnings (capped)
```

**Scenario 3: Prestige Ready**
```
add_lifetime_credits 1000000
Check prestige button enabled
Verify star core calculation
```
