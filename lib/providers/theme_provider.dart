import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode themeMode;
  final StorageService _storage = StorageService();

  ThemeProvider(this.themeMode);

  ThemeData get lightTheme => ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.light(
          primary: Color(0xFF1E1E1E),
          secondary: Color(0xFF424242),
        ),
      );

  ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.dark(
          primary: Color(0xFF121212),
          secondary: Color(0xFF2C2C2C),
        ),
      );

  void setTheme(ThemeMode mode) {
    themeMode = mode;
    _storage.saveThemeMode(mode);
    notifyListeners();
  }
}
