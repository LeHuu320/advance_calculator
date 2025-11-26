import 'dart:convert';

class CalculatorSettings {
  final int decimalPrecision; // 2..10
  final bool degreeMode; // true = degrees, false = radians
  final int historySize; // 25,50,100
  final bool haptic;
  final bool sound;
  final double displayFontSize;

  CalculatorSettings({
    required this.decimalPrecision,
    required this.degreeMode,
    required this.historySize,
    required this.haptic,
    required this.sound,
    required this.displayFontSize,
  });

  factory CalculatorSettings.defaults() => CalculatorSettings(
    decimalPrecision: 4,
    degreeMode: true,
    historySize: 50,
    haptic: true,
    sound: false,
    displayFontSize: 32.0,
  );

  Map<String, dynamic> toMap() => {
    'decimalPrecision': decimalPrecision,
    'degreeMode': degreeMode,
    'historySize': historySize,
    'haptic': haptic,
    'sound': sound,
    'displayFontSize': displayFontSize,
  };

  factory CalculatorSettings.fromMap(Map<String, dynamic> m) =>
      CalculatorSettings(
        decimalPrecision: (m['decimalPrecision'] ?? 4) as int,
        degreeMode: (m['degreeMode'] ?? true) as bool,
        historySize: (m['historySize'] ?? 50) as int,
        haptic: (m['haptic'] ?? true) as bool,
        sound: (m['sound'] ?? false) as bool,
        displayFontSize: (m['displayFontSize'] ?? 32.0).toDouble(),
      );

  String toJson() => jsonEncode(toMap());
  factory CalculatorSettings.fromJson(String json) =>
      CalculatorSettings.fromMap(jsonDecode(json));
}
