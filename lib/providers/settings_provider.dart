import 'package:flutter/foundation.dart';
import '../models/calculator_settings.dart';
import '../services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  CalculatorSettings _settings = CalculatorSettings.defaults();

  SettingsProvider() {
    _load();
  }

  CalculatorSettings get settings => _settings;

  Future<void> _load() async {
    _settings = StorageService.getSettings();
    notifyListeners();
  }

  Future<void> setDecimalPrecision(int p) async {
    _settings = CalculatorSettings(
      decimalPrecision: p,
      degreeMode: _settings.degreeMode,
      historySize: _settings.historySize,
      haptic: _settings.haptic,
      sound: _settings.sound,
      displayFontSize: _settings.displayFontSize,
    );
    await StorageService.saveSettings(_settings);
    notifyListeners();
  }

  Future<void> setDegreeMode(bool isDegree) async {
    _settings = CalculatorSettings(
      decimalPrecision: _settings.decimalPrecision,
      degreeMode: isDegree,
      historySize: _settings.historySize,
      haptic: _settings.haptic,
      sound: _settings.sound,
      displayFontSize: _settings.displayFontSize,
    );
    await StorageService.saveSettings(_settings);
    notifyListeners();
  }

  Future<void> setHistorySize(int size) async {
    _settings = CalculatorSettings(
      decimalPrecision: _settings.decimalPrecision,
      degreeMode: _settings.degreeMode,
      historySize: size,
      haptic: _settings.haptic,
      sound: _settings.sound,
      displayFontSize: _settings.displayFontSize,
    );
    await StorageService.saveSettings(_settings);
    notifyListeners();
  }

  Future<void> setHaptic(bool v) async {
    /* similar */
  }
  Future<void> setSound(bool v) async {
    /* similar */
  }

  Future<void> setDisplayFontSize(double fs) async {
    _settings = CalculatorSettings(
      decimalPrecision: _settings.decimalPrecision,
      degreeMode: _settings.degreeMode,
      historySize: _settings.historySize,
      haptic: _settings.haptic,
      sound: _settings.sound,
      displayFontSize: fs,
    );
    await StorageService.saveSettings(_settings);
    notifyListeners();
  }
}
