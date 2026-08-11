import 'package:flutter_test/flutter_test.dart';
import 'package:astro_salvage_tycoon/core/ads/fake_ad_provider.dart';
import 'package:astro_salvage_tycoon/core/billing/fake_payment_provider.dart';

void main() {
  group('FakeAdProvider Tests', () {
    late FakeAdProvider adProvider;

    setUp(() {
      adProvider = FakeAdProvider();
    });

    test('initializes successfully', () async {
      await adProvider.init();
      expect(adProvider.isReady(), false); // Not ready until cooldown passes
    });

    test('returns failure when simulating failure', () async {
      adProvider.setSimulatingFailure(true);
      await adProvider.init();
      
      final result = await adProvider.showRewardedAd('test_placement');
      expect(result['success'], false);
      expect(result['error'], isNotNull);
    });

    test('returns success with reward when not failing', () async {
      await adProvider.init();
      // Wait for cooldown
      await Future.delayed(const Duration(seconds: 31));
      
      final result = await adProvider.showRewardedAd('income_boost');
      expect(result['success'], true);
      expect(result['reward'], isNotNull);
    });

    test('getConsentState returns granted', () async {
      await adProvider.init();
      expect(adProvider.getConsentState(), 'granted');
    });

    test('banner placeholder returns widget info', () async {
      await adProvider.init();
      final banner = adProvider.showBannerPlaceholder('test_banner');
      expect(banner['type'], 'banner');
      expect(banner['placementId'], 'test_banner');
    });
  });

  group('FakePaymentProvider Tests', () {
    late FakePaymentProvider paymentProvider;

    setUp(() {
      paymentProvider = FakePaymentProvider();
    });

    test('initializes successfully', () async {
      await paymentProvider.init();
      expect(paymentProvider.getProviderName(), 'fake');
    });

    test('fetchProducts returns product list', () async {
      await paymentProvider.init();
      final products = await paymentProvider.fetchProducts();
      expect(products.length, greaterThan(0));
      expect(products.first['id'], isNotNull);
      expect(products.first['title'], isNotNull);
    });

    test('purchase succeeds when not simulating failure', () async {
      await paymentProvider.init();
      
      final result = await paymentProvider.purchase('remove_ads');
      expect(result['success'], true);
      expect(paymentProvider.hasRemoveAds, true);
    });

    test('purchase fails when simulating failure', () async {
      await paymentProvider.init();
      paymentProvider.setSimulatingFailure(true);
      
      final result = await paymentProvider.purchase('remove_ads');
      expect(result['success'], false);
      expect(result['error'], isNotNull);
    });

    test('VIP purchase grants both entitlements', () async {
      await paymentProvider.init();
      
      final result = await paymentProvider.purchase('vip_pass');
      expect(result['success'], true);
      expect(paymentProvider.hasVip, true);
      expect(paymentProvider.hasRemoveAds, true);
    });

    test('restorePurchases works', () async {
      await paymentProvider.init();
      await paymentProvider.purchase('remove_ads');
      
      final result = await paymentProvider.restorePurchases();
      expect(result['success'], true);
      expect(result['restored'], contains('remove_ads'));
    });

    test('reset clears purchases', () async {
      await paymentProvider.init();
      await paymentProvider.purchase('remove_ads');
      
      paymentProvider.reset();
      expect(paymentProvider.hasRemoveAds, false);
    });

    test('getEntitlements returns current state', () async {
      await paymentProvider.init();
      final entitlements = paymentProvider.getEntitlements();
      expect(entitlements.containsKey('remove_ads'), true);
      expect(entitlements.containsKey('vip'), true);
    });
  });

  group('Entitlement Logic Tests', () {
    test('remove_ads entitlement disables ads', () async {
      final provider = FakePaymentProvider();
      await provider.init();
      await provider.purchase('remove_ads');
      
      expect(provider.hasRemoveAds, true);
      expect(provider.hasVip, false);
    });

    test('VIP includes remove_ads', () async {
      final provider = FakePaymentProvider();
      await provider.init();
      await provider.purchase('vip_pass');
      
      expect(provider.hasVip, true);
      expect(provider.hasRemoveAds, true);
    });
  });
}
