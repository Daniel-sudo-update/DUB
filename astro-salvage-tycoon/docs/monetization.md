# Monetization Architecture

## Overview
This document describes the fake/skeleton monetization system and how to integrate real ads and payments in the future.

## Current State: Fake Mode

By default, the game uses **fake providers** that simulate ad and payment functionality without requiring real API keys or network calls.

### Fake Ad Provider (`lib/core/ads/fake_ad_provider.dart`)

```dart
class FakeAdProvider {
  Future<void> init();
  bool isReady([String placementId]);
  Future<Map<String, dynamic>> showRewardedAd(String placementId);
  Future<Map<String, dynamic>> showInterstitialAd(String placementId);
  Map<String, dynamic> showBannerPlaceholder(String placementId);
  String getConsentState();
  Future<void> requestConsent();
}
```

**Features:**
- Simulates 30-second cooldown between rewarded ads
- Returns simulated rewards based on placement ID
- Can be forced to fail via debug panel
- No network calls required
- No real AdMob SDK needed

### Fake Payment Provider (`lib/core/billing/fake_payment_provider.dart`)

```dart
class FakePaymentProvider {
  Future<void> init();
  Future<List<Map<String, dynamic>>> fetchProducts();
  Future<Map<String, dynamic>> purchase(String productId);
  Future<Map<String, dynamic>> restorePurchases();
  Map<String, dynamic> getEntitlements();
  bool hasEntitlement(String entitlementId);
  Future<bool> verifyPurchase(String productId);
  String getProviderName();
}
```

**Features:**
- Simulates all shop products with fake prices
- Grants entitlements locally (Remove Ads, VIP)
- Restore purchases works immediately
- Can be forced to fail via debug panel
- No real billing SDK needed

## Products & Entitlements

### Shop Products

| Product ID | Type | Price | Effect |
|------------|------|-------|--------|
| remove_ads | Entitlement | $4.99 | Disables interstitials/banners |
| vip_pass | Entitlement | $9.99 | +25% income, 8h offline, no ads |
| starter_pack | Pack | $2.99 | 500 Plasma + Cosmetic |
| plasma_small | Currency | $0.99 | 100 Plasma |
| plasma_medium | Currency | $4.99 | 500 Plasma |
| plasma_large | Currency | $9.99 | 1300 Plasma |

### Entitlements Logic

```dart
// Remove Ads entitlement
bool hasRemoveAds = paymentProvider.hasEntitlement('remove_ads') || 
                    paymentProvider.hasEntitlement('vip');

// VIP entitlement
bool hasVip = paymentProvider.hasEntitlement('vip');

// Income multiplier based on entitlements
double incomeMultiplier = 1.0;
if (hasVip) {
  incomeMultiplier *= 1.25; // +25%
} else if (hasRemoveAds) {
  incomeMultiplier *= 1.05; // +5%
}
```

## Integration Points for Real Monetization

### 1. Enabling Real Ads (AdMob)

**Step 1: Add Dependencies**
```yaml
# pubspec.yaml
dependencies:
  google_mobile_ads: ^4.0.0
```

**Step 2: Update Configuration**
```dart
// lib/core/config/app_config.dart
static const bool useFakeAds = false;
static const bool enableRealAds = true;
static const String? admobAppId = 'ca-app-pub-XXXXXXXXXXXXXXXX~YYYYYYYYYY';
static const String? admobBannerId = 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY';
static const String? admobInterstitialId = 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY';
static const String? admobRewardedId = 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY';
```

**Step 3: Create AdMob Adapter**
```dart
// lib/core/ads/admob_adapter.dart
class AdMobAdapter implements AdProviderInterface {
  final RewardedAd? _rewardedAd;
  final InterstitialAd? _interstitialAd;
  
  @override
  Future<void> init() async {
    await MobileAds.instance.initialize();
    // Load ads...
  }
  
  @override
  Future<Map<String, dynamic>> showRewardedAd(String placementId) async {
    // Show real AdMob rewarded ad
    // Return reward on completion
  }
  
  // Implement other methods...
}
```

**Step 4: Update Provider Selection**
```dart
// lib/core/ads/ad_provider_factory.dart
AdProviderInterface createAdProvider() {
  if (AppConfig.enableRealAds && !AppConfig.useFakeAds) {
    return AdMobAdapter();
  }
  return FakeAdProvider();
}
```

### 2. Enabling Real Payments (Google Play Billing)

**Option A: Direct Google Play Billing**

**Step 1: Add Dependencies**
```yaml
dependencies:
  in_app_purchase: ^3.1.0
```

**Step 2: Update Configuration**
```dart
// lib/core/config/app_config.dart
static const bool useFakeBilling = false;
static const bool enableRealPayments = true;
static const String paymentProvider = 'google_play';
```

**Step 3: Create Google Play Adapter**
```dart
// lib/core/billing/google_play_adapter.dart
class GooglePlayAdapter implements PaymentProviderInterface {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  
  @override
  Future<void> init() async {
    final available = await _inAppPurchase.isAvailable();
    if (!available) throw Exception('Billing not available');
    
    // Fetch products from Play Store
    final productIds = {'remove_ads', 'vip_pass', 'plasma_small', ...};
    final response = await _inAppPurchase.queryProductDetails(productIds);
    // Store products...
  }
  
  @override
  Future<Map<String, dynamic>> purchase(String productId) async {
    // Initiate real purchase flow
    // Handle purchase completion
    // Verify receipt
  }
  
  // Implement other methods...
}
```

**Option B: RevenueCat (Recommended)**

**Step 1: Add Dependencies**
```yaml
dependencies:
  purchases_flutter: ^6.0.0
```

**Step 2: Update Configuration**
```dart
// lib/core/config/app_config.dart
static const String paymentProvider = 'revenuecat';
static const String? revenueCatApiKey = 'REVENUECAT_API_KEY';
```

**Step 3: Create RevenueCat Adapter**
```dart
// lib/core/billing/revenuecat_adapter.dart
class RevenueCatAdapter implements PaymentProviderInterface {
  @override
  Future<void> init() async {
    await Purchases.setLogLevel(LogLevel.debug);
    await Purchases.configure(PurchasesConfiguration(AppConfig.revenueCatApiKey!));
  }
  
  @override
  Future<List<Map<String, dynamic>>> fetchProducts() async {
    final offerings = await Purchases.getOfferings();
    // Convert to product list
  }
  
  @override
  Future<Map<String, dynamic>> purchase(String productId) async {
    final result = await Purchases.purchasePackage(package);
    // Handle result
  }
  
  @override
  Future<Map<String, dynamic>> restorePurchases() async {
    final customerInfo = await Purchases.restorePurchases();
    // Return restored entitlements
  }
}
```

### 3. PayPal Warning

⚠️ **Important**: PayPal should NOT be used for digital goods on Google Play or App Store as it violates their terms of service. Use Google Play Billing for Android and App Store Connect for iOS for digital goods.

PayPal may only be used for:
- Physical goods
- Services outside the app
- Web-based purchases (not through app)

If you must support PayPal for compliant use cases:

```dart
// lib/core/billing/paypal_adapter.dart
class PayPalAdapter implements PaymentProviderInterface {
  // Only enable for non-digital goods
  // Requires server-side verification
  // Not recommended for this game
}
```

## Ad Placements

| Placement ID | Type | Trigger | Reward |
|--------------|------|---------|--------|
| income_boost | Rewarded | Manual tap | 2x income for 30min |
| offline_double | Rewarded | On offline claim | 2x offline earnings |
| instant_cargo | Rewarded | Manual tap | 500 credits |
| free_crate | Rewarded | Daily/Mission | 1 crate |
| drone_rush | Rewarded | Manual tap | 1000 scrap |
| interstitial_milestone | Interstitial | After milestone | None |

### Ad Frequency Capping

```dart
// lib/core/constants/game_constants.dart
static const int rewardedAdCooldown = 30; // seconds
static const int interstitialAdMinInterval = 180; // 3 minutes
```

### Remove Ads Behavior

When `remove_ads` entitlement is active:
- ❌ No interstitial ads shown
- ❌ No banner placeholders displayed
- ✅ Rewarded ads still available (optional)

## Testing Fake Monetization

### Debug Panel Controls

Access the debug panel (debug builds only) to test:

1. **Simulate Rewarded Ad Success**
   - Opens fake ad modal
   - Grants reward after delay
   
2. **Simulate Rewarded Ad Failure**
   - Toggle failure mode
   - Ad returns error instead of reward

3. **Simulate Purchase Success**
   - Select any product
   - Instant grant of entitlement/plasma

4. **Simulate Purchase Failure**
   - Toggle billing failure mode
   - Purchase returns error

5. **Reset Entitlements**
   - Clear all purchased entitlements
   - Test restore purchases flow

### Manual Test Checklist

See `docs/testing.md` for complete monetization test flows.

## Security Considerations

### For Fake Mode
- No secrets stored
- No network calls
- All logic client-side
- Safe for development/testing

### For Real Integration
- Never commit API keys to repository
- Use environment variables or secure storage
- Implement server-side receipt verification
- Use R8/ProGuard obfuscation in release builds
- Enable Play Integrity API (Android)

### Release Build Commands

```bash
# Build with obfuscation
flutter build appbundle --release --obfuscate --split-debug-info=build/debug_info

# Example key.properties (DO NOT COMMIT)
# android/key.properties
storePassword=YOUR_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=upload
storeFile=../keystore/upload-keystore.jks
```

## Migration Checklist

When moving from fake to real monetization:

- [ ] Obtain AdMob account and app IDs
- [ ] Set up Google Play Console / App Store Connect
- [ ] Configure in-app products
- [ ] Update `app_config.dart` with real flags
- [ ] Replace fake providers with real adapters
- [ ] Test thoroughly in sandbox/test environment
- [ ] Submit app for review (required for real payments)
- [ ] Monitor analytics and crash reports
- [ ] A/B test ad frequency and placement

## Support & Compliance

### Required Documentation for Stores

1. **Privacy Policy**: Must disclose data collection (if any)
2. **Terms of Service**: User agreement
3. **Data Safety Form**: Declare data practices
4. **Ads Declaration**: Disclose ad usage
5. **In-App Purchases**: Declare IAP presence

### Content Rating

- Declare presence of ads
- Declare in-app purchases
- Target audience: Everyone 10+ or Teen
- No gambling mechanics
- No loot boxes (only deterministic crates)
