import 'package:flutter/material.dart';
import '../models/calculation_history.dart';
import '../services/storage_service.dart';

class HistoryProvider extends ChangeNotifier {
  final StorageService _storage = StorageService();
  List<CalculationHistory> _history = [];

  List<CalculationHistory> get history => _history;

  HistoryProvider() {
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    _history = await _storage.loadHistory();
    notifyListeners();
  }

  void add(String expression, String result) {
    final entry = CalculationHistory(
      expression: expression,
      result: result,
      timestamp: DateTime.now(),
    );

    _history.insert(0, entry);
    _storage.saveHistory(_history);
    notifyListeners();
  }

  Future<void> clearHistory() async {
    _history.clear();
    await _storage.clearHistory();
    notifyListeners();
  }
}
