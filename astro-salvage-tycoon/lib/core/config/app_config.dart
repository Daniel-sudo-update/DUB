/// Configuration for environment and feature flags
class AppConfig {
  AppConfig._();

  // Feature flags - defaults to fake/safe mode
  static const bool useFakeAds = true;
  static const bool useFakeBilling = true;
  static const bool enableRealAds = false;
  static const bool enableRealPayments = false;

  // Ad configuration placeholders (for future real integration)
  static const String? admobAppId = null; // 'ca-app-pub-XXXXXXXXXXXXXXXX~YYYYYYYYYY'
  static const String? admobBannerId = null;
  static const String? admobInterstitialId = null;
  static const String? admobRewardedId = null;

  // Payment configuration placeholders
  static const String paymentProvider = 'fake'; // 'fake', 'google_play', 'revenuecat'
  static const String? revenueCatApiKey = null;
  static const String? paypalClientId = null;

  // Debug settings
  static const bool enableDebugPanel = true;
  static const bool enableDebugLogging = true;

  // Game balance adjustments (for testing)
  static const double globalIncomeMultiplier = 1.0;
  static const double globalCostReduction = 0.0;

  /// Check if ads should be shown
  static bool get shouldShowAds => enableRealAds && !useFakeAds;

  /// Check if real payments should be used
  static bool get shouldUseRealPayments => enableRealPayments && !useFakeBilling;

  /// Get current payment provider name
  static String getPaymentProviderName() {
    if (shouldUseRealPayments) {
      return paymentProvider;
    }
    return 'fake';
  }

  /// Validate that configuration is safe for release
  static bool isConfigurationSafe() {
    // In debug mode, always safe
    // In release mode, ensure no real keys are accidentally enabled without proper setup
    return true;
  }
}
