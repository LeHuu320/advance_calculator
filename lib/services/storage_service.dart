import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  static late SharedPreferences _pref;
  static const _historyKey = 'calc_history';
  static const _memoryKey = 'calc_memory';
  static const _themeKey = 'theme_mode';
  static const _settingsKey = 'calc_settings';

  static Future<void> init() async {
    _pref = await SharedPreferences.getInstance();
  }

  // History: store list of map {expr, result, ts}
  static Future<void> saveHistoryEntry(Map<String, dynamic> entry) async {
    final raw = _pref.getStringList(_historyKey) ?? [];
    raw.insert(0, jsonEncode(entry));
    final max = 50; // store last 50
    if (raw.length > max) raw.removeRange(max, raw.length);
    await _pref.setStringList(_historyKey, raw);
  }

  static List<Map<String, dynamic>> getHistory() {
    final raw = _pref.getStringList(_historyKey) ?? [];
    return raw.map((e) => Map<String, dynamic>.from(jsonDecode(e))).toList();
  }

  static Future<void> clearHistory() async => await _pref.remove(_historyKey);

  static Future<void> setMemory(double? value) async {
    if (value == null)
      await _pref.remove(_memoryKey);
    else
      await _pref.setDouble(_memoryKey, value);
  }

  static double? getMemory() =>
      _pref.containsKey(_memoryKey) ? _pref.getDouble(_memoryKey) : null;

  static Future<void> setThemeMode(String mode) =>
      _pref.setString(_themeKey, mode);
  static String? getThemeMode() => _pref.getString(_themeKey);
  static const _settingsKey = 'calc_settings';

  static Future<void> saveSettings(CalculatorSettings settings) async {
    await _pref.setString(_settingsKey, settings.toJson());
  }

  static CalculatorSettings getSettings() {
    final s = _pref.getString(_settingsKey);
    if (s == null) return CalculatorSettings.defaults();
    try {
      return CalculatorSettings.fromJson(s);
    } catch (_) {
      return CalculatorSettings.defaults();
    }
  }
}
