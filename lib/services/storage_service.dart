import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/calculation_history.dart';
import '../models/calculator_settings.dart';
import 'package:flutter/material.dart';

class StorageService {
  static const _memoryKey = "memory";
  static const _settingsKey = "settings";
  static const _historyKey = "history";
  static const _themeKey = "theme";
  static const _angleKey = "angleMode";

  // MEMORY -------------------------------------------
  Future<void> saveMemory(double? value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value == null) {
      prefs.remove(_memoryKey);
    } else {
      prefs.setDouble(_memoryKey, value);
    }
  }

  Future<double?> loadMemory() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_memoryKey);
  }

  // SETTINGS -----------------------------------------
  Future<void> saveCalculatorSettings(CalculatorSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }

  Future<CalculatorSettings> loadCalculatorSettings() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString(_settingsKey);
    if (data == null) return CalculatorSettings();
    return CalculatorSettings.fromJson(jsonDecode(data));
  }

  // HISTORY ------------------------------------------
  Future<void> saveHistory(List<CalculationHistory> list) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList(
      _historyKey,
      list.map((e) => jsonEncode(e.toJson())).toList(),
    );
  }

  Future<List<CalculationHistory>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_historyKey) ?? [];
    return raw.map((e) => CalculationHistory.fromJson(jsonDecode(e))).toList();
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(_historyKey);
  }

  // THEME --------------------------------------------
  Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt(_themeKey, mode.index);
  }

  Future<ThemeMode> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    int index = prefs.getInt(_themeKey) ?? 0;
    return ThemeMode.values[index];
  }

  // ANGLE MODE ----------------------------------------
  Future<void> saveAngleMode(bool isDegrees) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_angleKey, isDegrees);
  }

  Future<bool> loadAngleMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_angleKey) ?? true;
  }
}
