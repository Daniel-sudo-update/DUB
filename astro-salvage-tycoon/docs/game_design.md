# Astro Salvage Tycoon - Game Design Document

## Overview
Astro Salvage Tycoon is an idle/tycoon mobile game where players manage a space salvage station, collecting scrap from space debris and converting it into credits through upgrades and strategic progression.

## Core Loop
1. **Tap** to collect scrap manually
2. **Drones** automatically generate scrap over time
3. **Store** scrap in cargo bay (limited capacity)
4. **Sell** scrap for credits via refinery/market
5. **Upgrade** systems to increase efficiency
6. **Unlock** new sectors with better multipliers
7. **Research** permanent improvements
8. **Prestige** for long-term progression

## Resources

### Primary Resources
| Resource | Description | Acquisition |
|----------|-------------|-------------|
| Scrap | Raw material from space debris | Tapping, Drones, Offline |
| Credits | Soft currency | Selling scrap |
| Plasma | Premium currency | Daily rewards, Achievements, Purchases |
| Star Cores | Prestige currency | Prestige resets |

### Resource Caps
- Scrap: Limited by cargo capacity
- Credits: No cap
- Plasma: No cap
- Star Cores: No cap

## Progression Systems

### 1. Upgrades (Reset on Prestige)
| Upgrade | Effect | Base Cost |
|---------|--------|-----------|
| Tap Magnet | +0.5 tap power/level | 50 |
| Drone Fleet | +1 drone/level | 100 |
| Drone Efficiency | +20% drone production/level | 150 |
| Cargo Bay | +50 capacity/level | 75 |
| Refinery | +0.25 conversion rate/level | 200 |
| Market Price | +0.2 price multiplier/level | 250 |
| Offline Reactor | +10% offline income/level | 500 |
| Critical Scanner | +2% crit chance/level | 400 |
| Auto-Sell Manager | Unlocks auto-sell at 95% | 1000 |
| Sector Beacon | -10% sector costs/level | 2000 |

### 2. Research (Permanent - Survives Prestige)
| Research | Effect | Base Cost |
|----------|--------|-----------|
| Enhanced Magnets | +10% tap power/level | 1000 |
| Drone AI | +10% drone production/level | 1500 |
| Cargo Compression | +10% cargo capacity/level | 800 |
| Market Analytics | +10% sale price/level | 2000 |
| Offline Capacitors | +10% offline income/level | 3000 |
| Critical Targeting | +1% crit chance/level | 5000 |

### 3. Sectors
| Sector | Unlock Cost | Multiplier |
|--------|-------------|------------|
| Junk Belt | Free | 1.0x |
| Asteroid Field | 5,000 credits | 1.5x |
| Moon Scrapyard | 50,000 credits | 2.5x |
| Mars Orbit | 500,000 credits | 4.0x |
| Deep Space Salvage Zone | 5,000,000 credits | 6.0x |

### 4. Prestige System
- **Unlock**: 1,000,000 lifetime credits
- **Formula**: `star_cores = floor(sqrt(lifetime_credits / 1,000,000))`
- **Bonus**: +10% global income per Star Core
- **Resets**: Scrap, Credits, Upgrades, Sectors
- **Keeps**: Research, Achievements, Cosmetics, Plasma, Star Cores

## Features

### Daily Rewards
7-day cycle with increasing rewards:
1. 500 Credits
2. 200 Scrap
3. 25 Plasma
4. Free Crate
5. 30min Income Boost
6. 50 Plasma
7. 5,000 Credits + Special Reward

### Missions
3 daily missions from pool:
- Collect X Scrap
- Earn X Credits
- Buy X Upgrades
- Sell Cargo X times
- Watch X Rewarded Ads
- Reach Income Target

### Achievements
Long-term goals with one-time rewards:
- Tap milestones (1, 100, 1000)
- Scrap collection totals
- Credit earnings
- Upgrade purchases
- Drone ownership
- Sector exploration
- Prestige completion

### Cosmetics
Non-gameplay affecting visual customizations:
- Drone skins
- Background themes
- Tap effects
- Station themes

## Formulas

### Upgrade Cost
```
cost = base_cost * (1.5 ^ current_level)
```

### Research Cost
```
cost = base_cost * (cost_growth ^ current_level)
```

### Tap Power
```
power = base * (1 + upgrade_bonus) * (1 + research_bonus) * (1 + star_core_bonus) * sector_multiplier * entitlements
```

### Drone Production/Second
```
production = drone_count * base_production * (1 + efficiency_upgrades) * (1 + research_bonus) * (1 + star_core_bonus) * sector_multiplier * entitlements
```

### Sale Credits
```
credits = scrap_amount * refinery_rate * market_multiplier
```

### Prestige Star Cores
```
cores = floor(sqrt(lifetime_credits / 1,000,000))
```

### Offline Earnings
```
scrap = production_per_second * min(seconds_away, cap) * offline_research_bonus * offline_upgrade_bonus
credits = scrap * refinery_rate * market_multiplier
```

## Balance Guidelines

### Early Game (First Session)
- First upgrade within 30 seconds
- First sector unlock within 5 minutes
- Tutorial completion within 3 minutes

### Mid Game (Days 2-7)
- Multiple sectors unlocked
- Research investments beginning
- Daily engagement established

### Late Game (Week 2+)
- All sectors unlocked
- Heavy research investment
- First prestige consideration

### End Game (Month 1+)
- Multiple prestiges
- Maxed research
- Cosmetic collection focus

## UI/UX Principles

1. **One-Handed Play**: All important buttons within thumb reach
2. **Clear Feedback**: Floating numbers, haptic feedback, animations
3. **Readable Numbers**: K/M/B/T notation for large values
4. **Dark Theme**: Reduced eye strain for extended play
5. **Minimal Clutter**: Only show relevant information
6. **Smooth Transitions**: 60fps animations throughout

## Monetization (Fake/Skeleton)

### Rewarded Ad Placements
- Income boost (2x for 30 minutes)
- Double offline earnings
- Instant cargo sale
- Free crate
- Drone rush bonus

### In-App Purchases
- Remove Ads ($4.99)
- VIP Pass ($9.99) - +25% income, 8h offline, no ads
- Starter Pack ($2.99) - 500 Plasma + cosmetic
- Plasma packs ($0.99 - $9.99)

### Entitlements
- **Remove Ads**: Disables interstitials and banners
- **VIP**: Includes Remove Ads + income bonus + extended offline cap

## Technical Requirements

### Performance
- 60fps on mid-range devices
- < 100MB initial download
- < 500MB total storage
- Save/load < 1 second

### Compatibility
- Android API 21+
- Portrait orientation only
- Minimum 2GB RAM recommended

### Security
- Save file checksum verification
- No sensitive data storage
- Input validation on all values
- NaN/Infinity prevention
