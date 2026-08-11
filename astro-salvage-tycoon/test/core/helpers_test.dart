import 'package:flutter_test/flutter_test.dart';
import 'package:astro_salvage_tycoon/core/constants/game_constants.dart';
import 'package:astro_salvage_tycoon/core/utils/helpers.dart';

void main() {
  group('NumberFormatter Tests', () {
    test('formats small numbers correctly', () {
      expect(NumberFormatter.format(0), '0');
      expect(NumberFormatter.format(5), '5.00');
      expect(NumberFormatter.format(999), '999');
    });

    test('formats thousands correctly', () {
      expect(NumberFormatter.format(1000), '1.00K');
      expect(NumberFormatter.format(1500), '1.50K');
      expect(NumberFormatter.format(999999), '1000K');
    });

    test('formats millions correctly', () {
      expect(NumberFormatter.format(1000000), '1.00M');
      expect(NumberFormatter.format(3400000), '3.40M');
    });

    test('formats billions correctly', () {
      expect(NumberFormatter.format(1000000000), '1.00B');
      expect(NumberFormatter.format(5600000000), '5.60B');
    });

    test('handles negative numbers', () {
      expect(NumberFormatter.format(-1000), '-1.00K');
    });
  });

  group('SafeMath Tests', () {
    test('clamps NaN to minimum', () {
      expect(SafeMath.clamp(double.nan), 0);
    });

    test('clamps infinity to maximum', () {
      expect(SafeMath.clamp(double.infinity, max: 100), 100);
    });

    test('safeDivide handles division by zero', () {
      expect(SafeMath.safeDivide(10, 0), 0);
      expect(SafeMath.safeDivide(10, 0, defaultValue: -1), -1);
    });

    test('safeMultiply handles NaN', () {
      expect(SafeMath.safeMultiply(double.nan, 5), 0);
    });
  });

  group('ChecksumUtil Tests', () {
    test('generates consistent checksums', () {
      final data = '{"test": "data"}';
      final checksum1 = ChecksumUtil.generateChecksum(data);
      final checksum2 = ChecksumUtil.generateChecksum(data);
      expect(checksum1, checksum2);
    });

    test('verifies valid checksums', () {
      final data = '{"test": "data"}';
      final checksum = ChecksumUtil.generateChecksum(data);
      expect(ChecksumUtil.verifyChecksum(data, checksum), true);
    });

    test('rejects invalid checksums', () {
      final data = '{"test": "data"}';
      final wrongChecksum = 'invalid123';
      expect(ChecksumUtil.verifyChecksum(data, wrongChecksum), false);
    });
  });

  group('GameConstants Tests', () {
    test('has all sectors defined', () {
      expect(SectorData.allSectors.length, 5);
      expect(SectorData.allSectors.first.id, 'junk_belt');
      expect(SectorData.allSectors.last.id, 'deep_space');
    });

    test('sector multipliers increase progressively', () {
      for (int i = 1; i < SectorData.allSectors.length; i++) {
        expect(
          SectorData.allSectors[i].multiplier,
          greaterThan(SectorData.allSectors[i - 1].multiplier),
        );
      }
    });

    test('has all research defined', () {
      expect(ResearchData.allResearch.length, 6);
    });

    test('has all upgrades defined', () {
      expect(UpgradeData.allUpgrades.length, 10);
    });
  });

  group('TimeUtils Tests', () {
    test('formats duration correctly', () {
      expect(TimeUtils.formatDuration(30), '30s');
      expect(TimeUtils.formatDuration(90), '1m 30s');
      expect(TimeUtils.formatDuration(3661), '1h 1m');
    });

    test('calculates seconds components', () {
      expect(TimeUtils.secondsToHours(3600), 1);
      expect(TimeUtils.secondsToMinutes(60), 1);
      expect(TimeUtils.secondsRemainder(65), 5);
    });
  });
}
