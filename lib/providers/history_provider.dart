import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../models/calculation_history.dart';

class HistoryProvider extends ChangeNotifier {
  final StorageService storage = StorageService();
  final List<CalculationHistory> _items = [];

  List<CalculationHistory> get items => _items;
  List<CalculationHistory> get recentItems =>
      _items.reversed.take(3).toList();

  Future<void> load() async {
    final data = await storage.loadHistory();
    _items.clear();
    _items.addAll(data);
    notifyListeners();
  }

  Future<void> addHistory(String exp, String result) async {
    _items.add(CalculationHistory(
      expression: exp,
      result: result,
      timestamp: DateTime.now(),
    ));

    if (_items.length > 50) {
      _items.removeAt(0);
    }

    await storage.saveHistory(_items);
    notifyListeners();
  }

  Future<void> clear() async {
    _items.clear();
    await storage.saveHistory(_items);
    notifyListeners();
  }
}
