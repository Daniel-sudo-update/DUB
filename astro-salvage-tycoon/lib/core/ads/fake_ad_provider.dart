/// Fake ad provider - simulates rewarded ads and interstitials without real SDK
class FakeAdProvider {
  bool _isInitialized = false;
  bool _simulatingFailure = false;
  int _lastRewardedAdTime = 0;
  final Map<String, int> _placementCooldowns = {};

  /// Initialize the fake ad provider
  Future<void> init() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate init delay
    _isInitialized = true;
  }

  /// Check if ads are ready
  bool isReady([String placementId = 'default']) {
    if (!_isInitialized) return false;
    if (_simulatingFailure) return false;
    
    final lastAdTime = _placementCooldowns[placementId] ?? 0;
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return (now - lastAdTime) >= 30; // 30 second cooldown
  }

  /// Show a fake rewarded ad
  Future<Map<String, dynamic>> showRewardedAd(String placementId) async {
    if (!isReady(placementId)) {
      return {'success': false, 'error': 'Ad not ready', 'reward': null};
    }

    // Simulate ad viewing delay
    await Future.delayed(const Duration(seconds: 2));

    if (_simulatingFailure) {
      return {'success': false, 'error': 'Ad failed to load', 'reward': null};
    }

    // Record ad view time
    _lastRewardedAdTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    _placementCooldowns[placementId] = _lastRewardedAdTime;

    // Return simulated reward based on placement
    final reward = _getRewardForPlacement(placementId);
    return {
      'success': true,
      'error': null,
      'reward': reward,
    };
  }

  /// Show a fake interstitial ad (no reward)
  Future<Map<String, dynamic>> showInterstitialAd(String placementId) async {
    if (_simulatingFailure) {
      return {'success': false, 'error': 'Interstitial failed'};
    }

    await Future.delayed(const Duration(seconds: 1));
    
    final lastAdTime = _placementCooldowns['interstitial'] ?? 0;
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    
    if ((now - lastAdTime) < 180) { // 3 minute cooldown for interstitials
      return {'success': false, 'error': 'Too soon for interstitial'};
    }

    _placementCooldowns['interstitial'] = now;
    return {'success': true, 'error': null};
  }

  /// Get reward based on placement ID
  Map<String, dynamic> _getRewardForPlacement(String placementId) {
    switch (placementId) {
      case 'income_boost':
        return {'type': 'boost', 'amount': 30, 'duration': 1800}; // 30 min boost
      case 'offline_double':
        return {'type': 'multiplier', 'amount': 2}; // Double offline earnings
      case 'instant_cargo':
        return {'type': 'credits', 'amount': 500};
      case 'free_crate':
        return {'type': 'crate', 'amount': 1};
      case 'drone_rush':
        return {'type': 'scrap', 'amount': 1000};
      default:
        return {'type': 'credits', 'amount': 100};
    }
  }

  /// Show banner placeholder (fake - just returns widget info)
  Map<String, dynamic> showBannerPlaceholder(String placementId) {
    return {
      'type': 'banner',
      'placementId': placementId,
      'visible': !_simulatingFailure,
    };
  }

  /// Get consent state (fake - always granted for testing)
  String getConsentState() {
    return 'granted';
  }

  /// Request consent (fake - immediate grant)
  Future<void> requestConsent() async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  /// Toggle failure simulation for testing
  void setSimulatingFailure(bool value) {
    _simulatingFailure = value;
  }

  /// Check if currently simulating failures
  bool get isSimulatingFailure => _simulatingFailure;

  /// Get last rewarded ad timestamp
  int get lastRewardedAdTime => _lastRewardedAdTime;
}
