import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class HistoryProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _items = [];

  List<Map<String, dynamic>> get items => _items;

  HistoryProvider() {
    load();
  }

  void load() {
    _items = StorageService.getHistory();
    notifyListeners();
  }

  void clear() async {
    await StorageService.clearHistory();
    load();
  }

  void add(Map<String, dynamic> item) async {
    await StorageService.saveHistoryEntry(item);
    load();
  }
}
