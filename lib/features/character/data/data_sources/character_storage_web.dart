import 'package:shared_preferences/shared_preferences.dart';

class CharacterStorage {
  final _preferences = SharedPreferencesAsync();

  Future<String?> read(String key) => _preferences.getString(key);

  Future<void> write(String key, String payload) =>
      _preferences.setString(key, payload);
}
