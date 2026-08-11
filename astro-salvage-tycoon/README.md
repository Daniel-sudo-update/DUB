# Astro Salvage Tycoon

A complete idle/tycoon mobile game built with Flutter. Collect space scrap, upgrade your station, unlock new sectors, and become the ultimate space salvage tycoon!

## Features

### Core Gameplay
- **Tap Collection**: Tap to collect scrap from space debris
- **Drone Production**: Automated scrap collection
- **Cargo System**: Store and sell scrap for credits
- **Upgrades**: 10 different upgrade types to boost production
- **Sectors**: Unlock 5 different space sectors with increasing multipliers
- **Research**: Permanent upgrades that survive prestige
- **Prestige System**: Reset progress for permanent Star Core bonuses
- **Missions**: Daily objectives with rewards
- **Achievements**: Long-term goals with various rewards
- **Daily Rewards**: 7-day reward cycle
- **Offline Earnings**: Collect income while away
- **Cosmetics**: Customize your experience

### Monetization (Fake/Skeleton Mode)
- **Fake Ad Provider**: Simulated rewarded ads and interstitials
- **Fake Payment Provider**: Simulated in-app purchases
- **Entitlements**: Remove Ads and VIP Pass support
- **No Real Keys Required**: Game runs completely without API keys

## Project Structure

```
lib/
├── core/
│   ├── ads/           # Ad provider implementations
│   ├── billing/       # Payment provider implementations
│   ├── config/        # App configuration
│   ├── constants/     # Game constants and strings
│   ├── storage/       # Save/load functionality
│   ├── theme/         # App theming
│   └── utils/         # Helper utilities
├── features/
│   ├── game/          # Core game feature
│   │   ├── domain/    # Game state and calculators
│   │   ├── data/      # State management
│   │   └── presentation/ # UI screens
│   ├── upgrades/      # Upgrade system
│   ├── sectors/       # Sector system
│   ├── research/      # Research system
│   ├── prestige/      # Prestige system
│   ├── missions/      # Mission system
│   ├── achievements/  # Achievement system
│   ├── daily_rewards/ # Daily rewards
│   ├── offline_reward/# Offline earnings
│   ├── shop/          # In-game shop
│   ├── settings/      # Settings screen
│   └── onboarding/    # Tutorial
└── main.dart          # App entry point
```

## Setup

### Prerequisites
- Flutter SDK 3.5.0 or higher
- Dart 3.0 or higher
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository
2. Navigate to the project directory
3. Install dependencies:

```bash
flutter pub get
```

### Running the App

```bash
flutter run
```

### Building for Release

```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release --obfuscate --split-debug-info=build/debug_info
```

## Testing

### Run All Tests

```bash
flutter test
```

### Analyze Code

```bash
flutter analyze
```

## Fake Mode Explanation

By default, the game runs in **fake mode** where:

- **Ads are simulated**: No real AdMob integration required
- **Payments are simulated**: No real Google Play Billing or RevenueCat required
- **All features work**: You can test the complete game flow
- **No network calls**: Everything runs locally

### Enabling Real Ads/Payments (Future Integration)

To integrate real monetization later:

1. **For AdMob**:
   - Add `google_mobile_ads` package
   - Update `lib/core/config/app_config.dart` with real AdMob IDs
   - Replace `FakeAdProvider` with `AdMobAdapter`

2. **For Google Play Billing**:
   - Add `in_app_purchase` or RevenueCat package
   - Update `lib/core/config/app_config.dart` with real product IDs
   - Replace `FakePaymentProvider` with real provider

3. **Configuration Flags**:
   ```dart
   // In app_config.dart
   static const bool useFakeAds = false;
   static const bool useFakeBilling = false;
   static const bool enableRealAds = true;
   static const bool enableRealPayments = true;
   ```

## Game Constants

Key balance values can be found in `lib/core/constants/game_constants.dart`:

- Base tap power: 1.0
- Base drone production: 0.5 scrap/second
- Base cargo capacity: 100
- Prestige unlock threshold: 1,000,000 lifetime credits
- Star Core bonus: +10% per core
- Offline cap: 4 hours (8 hours with VIP)

## Security

- Save file integrity with SHA256 checksum
- No personal data collection
- No hardcoded secrets
- Minimal permissions (INTERNET only)
- Input validation and sanitization
- NaN/Infinity prevention

## Documentation

See the `docs/` folder for detailed documentation:

- `docs/game_design.md` - Complete game design document
- `docs/economy.md` - Economy formulas and balance
- `docs/monetization.md` - Monetization architecture
- `docs/security.md` - Security practices
- `docs/play_store.md` - Play Store listing guide
- `docs/testing.md` - QA checklist

## License

This project is proprietary. All rights reserved.

## Version

1.0.0+1
