import 'package:flutter/material.dart';
import '../utils/expression_parser.dart';
import '../services/storage_service.dart';
import 'history_provider.dart';
import 'package:provider/provider.dart';

class CalculatorProvider extends ChangeNotifier {
  String _expression = '';
  String? previousResult;
  String? errorMessage;
  bool shake = false;
  double? memoryValue;
  bool isDegree = true;

  String get expression => _expression;

  void onButtonPressed(String label) {
    switch (label) {
      case 'C':
        _expression = '';
        errorMessage = null;
        break;
      case 'CE':
        _clearEntry();
        break;
      case '=':
        _evaluate();
        break;
      case 'MR':
        memoryValue != null ? _expression += memoryValue.toString() : null;
        break;
      case 'MC':
        memoryValue = null;
        break;
      case 'M+':
        _memoryAdd();
        break;
      case 'M-':
        _memorySubtract();
        break;
      default:
        _expression += label;
    }
    notifyListeners();
  }

  void _clearEntry() {
    if (_expression.isNotEmpty) {
      _expression = _expression.substring(0, _expression.length - 1);
    }
  }

  void deleteLast() {
    _clearEntry();
    notifyListeners();
  }

  void clearAll() {
    _expression = '';
    notifyListeners();
  }

  Future<void> _evaluate() async {
    try {
      final value = ExpressionParser.evaluate(_expression, degree: isDegree);
      previousResult = value.toString();
      errorMessage = null;
      // save history
      await StorageService.saveHistoryEntry({
        'expr': _expression,
        'result': previousResult,
        'ts': DateTime.now().toIso8601String(),
      });
      _expression = previousResult ?? '';
    } catch (e) {
      errorMessage = e.toString();
      _playShake();
    }
    notifyListeners();
  }

  void _playShake() {
    shake = true;
    notifyListeners();
    Future.delayed(Duration(milliseconds: 200), () {
      shake = false;
      notifyListeners();
    });
  }

  void _memoryAdd() {
    try {
      final v = ExpressionParser.evaluate(_expression, degree: isDegree);
      memoryValue = (memoryValue ?? 0) + v;
      StorageService.setMemory(memoryValue);
    } catch (e) {
      errorMessage = 'Memory error';
    }
  }

  void _memorySubtract() {
    try {
      final v = ExpressionParser.evaluate(_expression, degree: isDegree);
      memoryValue = (memoryValue ?? 0) - v;
      StorageService.setMemory(memoryValue);
    } catch (e) {
      errorMessage = 'Memory error';
    }
  }

  void openHistory(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => HistoryScreen()));
  }
}
