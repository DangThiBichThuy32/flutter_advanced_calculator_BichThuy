import 'package:flutter/material.dart';
import '../models/calculator_mode.dart';
import '../models/calculator_settings.dart';
import '../providers/history_provider.dart';
import '../utils/calculator_logic.dart';
import '../services/storage_service.dart';

class CalculatorProvider extends ChangeNotifier {
  String expression = "";
  String result = "0";
  String? errorMessage;

  CalculatorMode mode = CalculatorMode.basic;
  CalculatorSettings settings = CalculatorSettings();

  double? memoryValue;
  final StorageService _storage = StorageService();
  HistoryProvider? _history;

  String? get error => errorMessage;

  CalculatorProvider({bool angleMode = true}) {
    settings.angleMode = angleMode;
    _loadSettings();
  }

  void attachHistory(HistoryProvider history) {
    _history = history;
  }

  Future<void> _loadSettings() async {
    memoryValue = await _storage.loadMemory();
    settings = await _storage.loadCalculatorSettings();
  }

  // ---------------- MODE ----------------
  void setMode(CalculatorMode newMode) {
    mode = newMode;
    expression = "";
    result = "0";
    errorMessage = null;
    notifyListeners();
  }

  // ---------------- INPUT ----------------
  void input(String value) {
    if (errorMessage != null) {
      errorMessage = null;
      expression = "";
    }
    expression += value;
    notifyListeners();
  }

  void clear() {
    expression = "";
    result = "0";
    errorMessage = null;
    notifyListeners();
  }

  void deleteLast() {
    if (expression.isNotEmpty) {
      expression = expression.substring(0, expression.length - 1);
      notifyListeners();
    }
  }

  // ---------------- EVALUATE ----------------
  void evaluate() {
    final output = CalculatorLogic.calculate(expression, settings);

    if (output == "ERR") {
      errorMessage = "Invalid Expression";
    } else {
      result = output;
      errorMessage = null;

      // ⭐ lưu lịch sử
      if (_history != null) {
        _history!.add(expression, result);
      }
    }

    notifyListeners();
  }

  // --------------- MEMORY ----------------
  Future<void> memoryClear() async {
    memoryValue = null;
    await _storage.saveMemory(null);
    notifyListeners();
  }

  Future<void> memoryAdd() async {
    double current = double.tryParse(result) ?? 0;
    memoryValue = (memoryValue ?? 0) + current;
    await _storage.saveMemory(memoryValue);
    notifyListeners();
  }

  Future<void> memorySubtract() async {
    double current = double.tryParse(result) ?? 0;
    memoryValue = (memoryValue ?? 0) - current;
    await _storage.saveMemory(memoryValue);
    notifyListeners();
  }

  void memoryRecall() {
    if (memoryValue != null) {
      expression += memoryValue.toString();
      notifyListeners();
    }
  }

  // --------------- SETTINGS ----------------
  Future<void> setSettings(CalculatorSettings newSettings) async {
    settings = newSettings;
    await _storage.saveCalculatorSettings(newSettings);
    notifyListeners();
  }
}
