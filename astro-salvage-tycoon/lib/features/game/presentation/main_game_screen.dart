import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/game_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/helpers.dart';
import '../domain/game_state.dart';
import '../data/game_state_notifier.dart';

/// Main game screen with tap collection area and resource display
class MainGameScreen extends ConsumerStatefulWidget {
  const MainGameScreen({super.key});

  @override
  ConsumerState<MainGameScreen> createState() => _MainGameScreenState();
}

class _MainGameScreenState extends ConsumerState<MainGameScreen> with WidgetsBindingObserver {
  final Random _random = Random();
  final List<_FloatingNumber> _floatingNumbers = [];
  
  bool _isProcessingTap = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      // Save game when app is paused
      ref.read(gameStateNotifierProvider.notifier).saveGame();
    }
  }

  void _handleTap() {
    if (_isProcessingTap) return;
    
    final state = ref.read(gameStateNotifierProvider);
    final notifier = ref.read(gameStateNotifierProvider.notifier);
    
    // Get active sector
    final activeSector = SectorData.allSectors.firstWhere(
      (s) => s.id == state.activeSectorId,
      orElse: () => SectorData.allSectors.first,
    );

    // Calculate tap power (simplified - no entitlements for now)
    double tapPower = GameConstants.baseTapPower;
    
    // Add upgrade bonus
    final tapMagnetLevel = state.upgrades['tap_magnet'] ?? 0;
    tapPower += tapMagnetLevel * 0.5;

    // Add research bonus
    final enhancedMagnetsLevel = state.research['enhanced_magnets'] ?? 0;
    tapPower *= (1 + enhancedMagnetsLevel * 0.10);

    // Add prestige bonus
    tapPower *= (1 + state.starCores * GameConstants.starCoreBonus);

    // Add sector multiplier
    tapPower *= activeSector.multiplier;

    // Check for critical hit
    bool isCrit = false;
    double critChance = 0;
    
    final criticalScannerLevel = state.upgrades['critical_scanner'] ?? 0;
    critChance += criticalScannerLevel * 0.02;
    
    final criticalTargetingLevel = state.research['critical_targeting'] ?? 0;
    critChance += criticalTargetingLevel * 0.01;
    
    critChance = critChance.clamp(0, GameConstants.maxCritChance);
    
    if (_random.nextDouble() < critChance) {
      isCrit = true;
      tapPower *= 2; // Critical hits deal double
    }

    // Get cargo capacity
    int cargoCapacity = GameConstants.baseCargoCapacity;
    final cargoBayLevel = state.upgrades['cargo_bay'] ?? 0;
    cargoCapacity += (cargoBayLevel * 50).toInt();
    
    final cargoCompressionLevel = state.research['cargo_compression'] ?? 0;
    cargoCapacity = (cargoCapacity * (1 + cargoCompressionLevel * 0.10)).toInt();

    // Check if cargo is full
    if (state.scrap >= cargoCapacity) {
      _showSnackBar('Cargo bay is full! Sell scrap to continue.');
      return;
    }

    // Add scrap
    notifier.addScrap(tapPower);
    notifier.recordTap();

    // Haptic feedback
    HapticFeedback.lightImpact();

    // Show floating number
    setState(() {
      _floatingNumbers.add(_FloatingNumber(
        value: tapPower.toInt(),
        isCritical: isCrit,
        offset: Offset(
          (_random.nextDouble() - 0.5) * 60,
          (_random.nextDouble() - 0.5) * 60,
        ),
      ));
    });

    // Clean up old floating numbers
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _floatingNumbers.removeWhere((fn) => fn.value == tapPower.toInt());
        });
      }
    });
  }

  void _sellCargo() {
    final state = ref.read(gameStateNotifierProvider);
    final notifier = ref.read(gameStateNotifierProvider.notifier);

    if (state.scrap <= 0) {
      _showSnackBar('No scrap to sell!');
      return;
    }

    // Calculate sale value
    double refineryRate = GameConstants.baseRefineryRate;
    final refineryLevel = state.upgrades['refinery'] ?? 0;
    refineryRate += refineryLevel * 0.25;

    double marketMultiplier = GameConstants.baseMarketPrice;
    final marketLevel = state.upgrades['market_price'] ?? 0;
    marketMultiplier += marketLevel * 0.2;

    final marketAnalyticsLevel = state.research['market_analytics'] ?? 0;
    marketMultiplier *= (1 + marketAnalyticsLevel * 0.10);

    final creditsEarned = (state.scrap * refineryRate * marketMultiplier).toInt();

    // Update state
    notifier.addCredits(creditsEarned);
    notifier.state = state.copyWith(scrap: 0);
    notifier.recordCargoSold();

    HapticFeedback.mediumImpact();
    _showSnackBar('Sold scrap for ${NumberFormatter.format(creditsEarned)} credits!');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(gameStateNotifierProvider);

    // Get active sector
    final activeSector = SectorData.allSectors.firstWhere(
      (s) => s.id == state.activeSectorId,
      orElse: () => SectorData.allSectors.first,
    );

    // Calculate cargo capacity
    int cargoCapacity = GameConstants.baseCargoCapacity;
    final cargoBayLevel = state.upgrades['cargo_bay'] ?? 0;
    cargoCapacity += (cargoBayLevel * 50).toInt();
    
    final cargoCompressionLevel = state.research['cargo_compression'] ?? 0;
    cargoCapacity = (cargoCapacity * (1 + cargoCompressionLevel * 0.10)).toInt();

    // Calculate drone production
    double droneProduction = 0;
    final droneFleetLevel = state.upgrades['drone_fleet'] ?? 0;
    droneProduction = droneFleetLevel * GameConstants.baseDroneProduction;
    
    final droneEfficiencyLevel = state.upgrades['drone_efficiency'] ?? 0;
    droneProduction *= (1 + droneEfficiencyLevel * 0.2);

    final droneAiLevel = state.research['drone_ai'] ?? 0;
    droneProduction *= (1 + droneAiLevel * 0.10);

    droneProduction *= activeSector.multiplier;
    droneProduction *= (1 + state.starCores * GameConstants.starCoreBonus);

    // Calculate income per second
    final incomePerSecond = droneProduction;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Resource bar at top
            _buildResourceBar(state),
            
            // Main game area
            Expanded(
              child: Stack(
                children: [
                  // Background with gradient
                  Container(
                    decoration: BoxDecoration(
                      gradient: AppTheme.tapAreaGradient,
                    ),
                  ),
                  
                  // Central tap area
                  Center(
                    child: GestureDetector(
                      onTap: _handleTap,
                      child: Container(
                        width: 250,
                        height: 250,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              const Color(AppColors.primaryCyan).withOpacity(0.3),
                              const Color(AppColors.background),
                            ],
                          ),
                          border: Border.all(
                            color: const Color(AppColors.primaryCyan),
                            width: 3,
                          ),
                          boxShadow: AppTheme.glowEffect(
                            const Color(AppColors.primaryCyan),
                            blur: 20,
                            spread: 5,
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.rocket_launch,
                                size: 80,
                                color: Color(AppColors.primaryCyan),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                AppStrings.tapToCollect,
                                style: const TextStyle(
                                  color: Color(AppColors.textPrimary),
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  // Floating numbers overlay
                  ..._floatingNumbers.map((fn) => Positioned(
                    left: MediaQuery.of(context).size.width / 2 + fn.offset.dx,
                    top: MediaQuery.of(context).size.height / 2 + fn.offset.dy,
                    child: _FloatingNumberWidget(floatingNumber: fn),
                  )),
                ],
              ),
            ),
            
            // Cargo and sell section
            _buildCargoSection(state, cargoCapacity),
            
            // Bottom navigation
            _buildBottomNav(state, activeSector, incomePerSecond),
          ],
        ),
      ),
    );
  }

  Widget _buildResourceBar(GameState state) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: const Color(AppColors.surface),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildResourceItem(
            icon: Icons.build,
            label: AppStrings.scrap,
            value: NumberFormatter.format(state.scrap.toInt()),
            color: const Color(AppColors.primaryCyan),
          ),
          _buildResourceItem(
            icon: Icons.attach_money,
            label: AppStrings.credits,
            value: NumberFormatter.format(state.credits),
            color: const Color(AppColors.successGreen),
          ),
          _buildResourceItem(
            icon: Icons.bolt,
            label: AppStrings.plasma,
            value: NumberFormatter.format(state.plasma),
            color: const Color(AppColors.rarePurple),
          ),
          _buildResourceItem(
            icon: Icons.star,
            label: AppStrings.starCores,
            value: NumberFormatter.format(state.starCores),
            color: const Color(AppColors.premiumGold),
          ),
        ],
      ),
    );
  }

  Widget _buildResourceItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Color(AppColors.textSecondary),
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildCargoSection(GameState state, int cargoCapacity) {
    final cargoPercent = state.scrap / cargoCapacity;
    
    return Container(
      padding: const EdgeInsets.all(16),
      color: const Color(AppColors.surface),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Cargo Bay',
                style: const TextStyle(
                  color: Color(AppColors.textPrimary),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${NumberFormatter.format(state.scrap.toInt())} / ${NumberFormatter.format(cargoCapacity)}',
                style: const TextStyle(
                  color: Color(AppColors.textSecondary),
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: cargoPercent.clamp(0, 1),
              backgroundColor: const Color(AppColors.background),
              valueColor: AlwaysStoppedAnimation<Color>(
                cargoPercent >= 0.95 
                    ? const Color(AppColors.error) 
                    : const Color(AppColors.primaryCyan),
              ),
              minHeight: 12,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: state.scrap > 0 ? _sellCargo : null,
              icon: const Icon(Icons.shopping_cart),
              label: const Text('SELL CARGO'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(AppColors.secondaryOrange),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(GameState state, SectorData activeSector, double incomePerSecond) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: const Color(AppColors.surface),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Income info
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.trending_up,
                size: 16,
                color: Color(AppColors.successGreen),
              ),
              const SizedBox(width: 4),
              Text(
                'Income: ${NumberFormatter.format(incomePerSecond.toInt())}/s',
                style: const TextStyle(
                  color: Color(AppColors.successGreen),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 16),
              const Icon(
                Icons.location_on,
                size: 16,
                color: Color(AppColors.textSecondary),
              ),
              const SizedBox(width: 4),
              Text(
                activeSector.name,
                style: const TextStyle(
                  color: Color(AppColors.textSecondary),
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Navigation buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNavButton(Icons.upgrade, 'Upgrades'),
              _buildNavButton(Icons.explore, 'Sectors'),
              _buildNavButton(Icons.psychology, 'Research'),
              _buildNavButton(Icons.auto_awesome, 'Prestige'),
              _buildNavButton(Icons.settings, 'Settings'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: const Color(AppColors.primaryCyan), size: 28),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Color(AppColors.textPrimary),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _FloatingNumber {
  final int value;
  final bool isCritical;
  final Offset offset;

  _FloatingNumber({
    required this.value,
    required this.isCritical,
    required this.offset,
  });
}

class _FloatingNumberWidget extends StatelessWidget {
  final _FloatingNumber floatingNumber;

  const _FloatingNumberWidget({required this.floatingNumber});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: 0,
      duration: const Duration(milliseconds: 800),
      child: Transform.translate(
        offset: const Offset(0, -50),
        child: Text(
          '+${floatingNumber.value}',
          style: TextStyle(
            color: floatingNumber.isCritical 
                ? const Color(AppColors.premiumGold) 
                : const Color(AppColors.primaryCyan),
            fontSize: floatingNumber.isCritical ? 28 : 20,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                color: floatingNumber.isCritical 
                    ? const Color(AppColors.premiumGold).withOpacity(0.8)
                    : const Color(AppColors.primaryCyan).withOpacity(0.8),
                blurRadius: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
