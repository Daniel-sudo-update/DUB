import 'dart:math';

/// Utility functions for number formatting (1.2K, 3.4M, 5.6B)
class NumberFormatter {
  static const List<String> _suffixes = ['', 'K', 'M', 'B', 'T', 'Qa', 'Qi', 'Sx', 'Sp', 'Oc'];

  static String format(num value) {
    if (value < 0) return '-${format(-value)}';
    if (value == 0) return '0';
    
    // Handle very small numbers
    if (value < 1 && value > 0) {
      return value.toStringAsFixed(3);
    }
    
    int suffixIndex = 0;
    double numValue = value.toDouble();
    
    while (numValue >= 1000 && suffixIndex < _suffixes.length - 1) {
      numValue /= 1000;
      suffixIndex++;
    }
    
    if (numValue >= 100) {
      return '${numValue.toStringAsFixed(0)}${_suffixes[suffixIndex]}';
    } else if (numValue >= 10) {
      return '${numValue.toStringAsFixed(1)}${_suffixes[suffixIndex]}';
    } else {
      return '${numValue.toStringAsFixed(2)}${_suffixes[suffixIndex]}';
    }
  }

  static String formatInt(int value) {
    if (value < 1000) return value.toString();
    return format(value);
  }

  static String formatDouble(double value) {
    return format(value);
  }
}

/// Safe math utilities to prevent NaN/Infinity
class SafeMath {
  static double clamp(double value, {double min = 0, double max = double.infinity}) {
    if (value.isNaN || value.isInfinite) return min;
    return value.clamp(min, max);
  }

  static int clampInt(int value, {int min = 0, int max = 9223372036854775807}) {
    return value.clamp(min, max);
  }

  static double safeDivide(double a, double b, {double defaultValue = 0}) {
    if (b == 0 || a.isNaN || b.isNaN || a.isInfinite || b.isInfinite) {
      return defaultValue;
    }
    final result = a / b;
    if (result.isNaN || result.isInfinite) return defaultValue;
    return result;
  }

  static double safeMultiply(double a, double b, {double defaultValue = 0}) {
    if (a.isNaN || b.isNaN || a.isInfinite || b.isInfinite) {
      return defaultValue;
    }
    final result = a * b;
    if (result.isNaN || result.isInfinite) return defaultValue;
    return result;
  }

  static double safeAdd(double a, double b, {double defaultValue = 0}) {
    if (a.isNaN || b.isNaN || a.isInfinite || b.isInfinite) {
      return defaultValue;
    }
    final result = a + b;
    if (result.isNaN || result.isInfinite) return defaultValue;
    return result;
  }

  static int randomInRange(Random random, int min, int max) {
    if (min >= max) return min;
    return min + random.nextInt(max - min + 1);
  }

  static double weightedRandom(Random random, List<double> weights) {
    final total = weights.fold<double>(0, (sum, w) => sum + w);
    if (total == 0) return 0;
    
    final randomValue = random.nextDouble() * total;
    var cumulative = 0.0;
    
    for (int i = 0; i < weights.length; i++) {
      cumulative += weights[i];
      if (randomValue <= cumulative) {
        return i.toDouble();
      }
    }
    
    return (weights.length - 1).toDouble();
  }
}

/// Time utilities
class TimeUtils {
  static int getUtcTimestamp() {
    return DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
  }

  static DateTime fromUtcTimestamp(int timestamp) {
    return DateTime.fromMillisecondsSinceEpoch(timestamp * 1000, isUtc: true);
  }

  static int secondsToHours(int seconds) => seconds ~/ 3600;
  static int secondsToMinutes(int seconds) => (seconds % 3600) ~/ 60;
  static int secondsRemainder(int seconds) => seconds % 60;

  static String formatDuration(int seconds) {
    if (seconds < 60) return '${seconds}s';
    if (seconds < 3600) {
      final mins = secondsToMinutes(seconds);
      final secs = secondsRemainder(seconds);
      return '${mins}m ${secs}s';
    }
    final hours = secondsToHours(seconds);
    final mins = secondsToMinutes(seconds);
    return '${hours}h ${mins}m';
  }

  static bool isSameDay(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  static int daysBetween(DateTime d1, DateTime d2) {
    final d1Date = DateTime(d1.year, d1.month, d1.day);
    final d2Date = DateTime(d2.year, d2.month, d2.day);
    return d2Date.difference(d1Date).inDays;
  }
}

/// Simple checksum for save integrity
class ChecksumUtil {
  static String generateChecksum(String data) {
    // Simple hash for save integrity (not cryptographic security)
    int hash = 0;
    for (int i = 0; i < data.length; i++) {
      hash = ((hash << 5) - hash) + data.codeUnitAt(i);
      hash &= hash; // Convert to 32-bit integer
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }

  static bool verifyChecksum(String data, String checksum) {
    return generateChecksum(data) == checksum;
  }
}
