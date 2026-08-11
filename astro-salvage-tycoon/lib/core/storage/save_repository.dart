import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/game_constants.dart';
import '../domain/game_state.dart';

/// Save repository with integrity checking
class SaveRepository {
  static const String _saveKey = 'astro_salvage_save';
  static const String _checksumKey = 'astro_salvage_checksum';

  /// Save game state to local storage
  Future<bool> save(GameState state) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Convert to JSON
      final jsonMap = state.toJson();
      final jsonString = jsonEncode(jsonMap);
      
      // Generate checksum
      final checksum = _generateChecksum(jsonString);
      
      // Save both data and checksum
      await prefs.setString(_saveKey, jsonString);
      await prefs.setString(_checksumKey, checksum);
      
      return true;
    } catch (e) {
      print('Save error: $e');
      return false;
    }
  }

  /// Load game state from local storage
  Future<GameState?> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      final jsonString = prefs.getString(_saveKey);
      final storedChecksum = prefs.getString(_checksumKey);
      
      if (jsonString == null || storedChecksum == null) {
        return null;
      }
      
      // Verify checksum
      if (!_verifyChecksum(jsonString, storedChecksum)) {
        print('Checksum verification failed - save may be corrupted');
        return null;
      }
      
      // Parse JSON
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final state = GameState.fromJson(jsonMap);
      
      return state;
    } catch (e) {
      print('Load error: $e');
      return null;
    }
  }

  /// Clear saved data
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_saveKey);
    await prefs.remove(_checksumKey);
  }

  /// Generate SHA256 checksum for data integrity
  String _generateChecksum(String data) {
    final bytes = utf8.encode(data);
    final hash = sha256.convert(bytes);
    return hash.toString();
  }

  /// Verify checksum matches data
  bool _verifyChecksum(String data, String checksum) {
    return _generateChecksum(data) == checksum;
  }
}
