import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode mode = ThemeMode.system;

  ThemeData get light => ThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFF1E1E1E),
    colorScheme: ColorScheme.light(secondary: Color(0xFFFF6B6B)),
    cardColor: Color(0xFFF5F5F5),
  );

  ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    primaryColor: Color(0xFF121212),
    colorScheme: ColorScheme.dark(secondary: Color(0xFF4ECDC4)),
    cardColor: Color(0xFF2C2C2C),
  );

  ThemeProvider() {
    final modeStr = StorageService.getThemeMode();
    if (modeStr != null) {
      mode = modeStr == 'dark'
          ? ThemeMode.dark
          : (modeStr == 'light' ? ThemeMode.light : ThemeMode.system);
    }
  }

  void setMode(ThemeMode m) {
    mode = m;
    StorageService.setThemeMode(
      m == ThemeMode.dark
          ? 'dark'
          : (m == ThemeMode.light ? 'light' : 'system'),
    );
    notifyListeners();
  }
}
