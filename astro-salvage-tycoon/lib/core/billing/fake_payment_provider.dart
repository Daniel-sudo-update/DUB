/// Fake payment provider - simulates purchases without real SDK
class FakePaymentProvider {
  bool _isInitialized = false;
  bool _simulatingFailure = false;
  final Set<String> _purchasedProductIds = {};
  final Map<String, dynamic> _entitlements = {};

  /// Initialize the fake payment provider
  Future<void> init() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _isInitialized = true;
    
    // Load entitlements from "storage" (in-memory for fake)
    _entitlements['remove_ads'] = false;
    _entitlements['vip'] = false;
  }

  /// Fetch available products (fake list)
  Future<List<Map<String, dynamic>>> fetchProducts() async {
    if (!_isInitialized) return [];

    await Future.delayed(const Duration(milliseconds: 200));

    return [
      {
        'id': 'remove_ads',
        'title': 'Remove Ads',
        'description': 'Remove all interstitial and banner ads permanently',
        'price': '\$4.99',
        'type': 'entitlement',
      },
      {
        'id': 'vip_pass',
        'title': 'VIP Pass',
        'description': 'Premium benefits: +25% income, 8h offline cap, no ads',
        'price': '\$9.99',
        'type': 'entitlement',
      },
      {
        'id': 'starter_pack',
        'title': 'Starter Pack',
        'description': '500 Plasma + Exclusive Drone Skin',
        'price': '\$2.99',
        'type': 'pack',
      },
      {
        'id': 'plasma_small',
        'title': 'Plasma Small',
        'description': '100 Plasma',
        'price': '\$0.99',
        'type': 'plasma',
      },
      {
        'id': 'plasma_medium',
        'title': 'Plasma Medium',
        'description': '500 Plasma',
        'price': '\$4.99',
        'type': 'plasma',
      },
      {
        'id': 'plasma_large',
        'title': 'Plasma Large',
        'description': '1200 Plasma + 100 Bonus',
        'price': '\$9.99',
        'type': 'plasma',
      },
    ];
  }

  /// Simulate a purchase
  Future<Map<String, dynamic>> purchase(String productId) async {
    if (!_isInitialized) {
      return {'success': false, 'error': 'Payment provider not initialized'};
    }

    if (_simulatingFailure) {
      return {'success': false, 'error': 'Purchase failed (simulated)'};
    }

    // Simulate purchase processing
    await Future.delayed(const Duration(seconds: 1));

    // Record purchase
    _purchasedProductIds.add(productId);

    // Grant entitlements based on product
    switch (productId) {
      case 'remove_ads':
        _entitlements['remove_ads'] = true;
        break;
      case 'vip_pass':
        _entitlements['vip'] = true;
        _entitlements['remove_ads'] = true; // VIP includes remove ads
        break;
      case 'starter_pack':
        // Handled by game logic for plasma grant
        break;
      case 'plasma_small':
      case 'plasma_medium':
      case 'plasma_large':
        // Handled by game logic for plasma grant
        break;
    }

    return {
      'success': true,
      'error': null,
      'productId': productId,
      'entitlements': _entitlements,
    };
  }

  /// Restore purchases (fake)
  Future<Map<String, dynamic>> restorePurchases() async {
    if (!_isInitialized) {
      return {'success': false, 'error': 'Payment provider not initialized'};
    }

    await Future.delayed(const Duration(milliseconds: 500));

    return {
      'success': true,
      'error': null,
      'restored': _purchasedProductIds.toList(),
      'entitlements': _entitlements,
    };
  }

  /// Get current entitlements
  Map<String, dynamic> getEntitlements() {
    return Map.unmodifiable(_entitlements);
  }

  /// Check if a specific entitlement is active
  bool hasEntitlement(String entitlementId) {
    return _entitlements[entitlementId] == true;
  }

  /// Verify purchase (fake - always valid for purchased items)
  Future<bool> verifyPurchase(String productId) async {
    return _purchasedProductIds.contains(productId);
  }

  /// Get provider name
  String getProviderName() {
    return 'fake';
  }

  /// Toggle failure simulation
  void setSimulatingFailure(bool value) {
    _simulatingFailure = value;
  }

  /// Check if currently simulating failures
  bool get isSimulatingFailure => _simulatingFailure;

  /// Reset purchases (for testing)
  void reset() {
    _purchasedProductIds.clear();
    _entitlements['remove_ads'] = false;
    _entitlements['vip'] = false;
  }

  /// Check if remove ads is active
  bool get hasRemoveAds => _entitlements['remove_ads'] == true;

  /// Check if VIP is active
  bool get hasVip => _entitlements['vip'] == true;
}
