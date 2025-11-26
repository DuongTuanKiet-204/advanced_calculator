import 'package:flutter/material.dart';
import '../utils/calculator_logic.dart';
import '../services/storage_service.dart';
import '../providers/history_provider.dart';
import '../providers/settings_provider.dart';

class CalculatorProvider extends ChangeNotifier {
  final StorageService storage;
  final HistoryProvider historyProvider;
  late SettingsProvider settings;

  CalculatorProvider({
    required this.storage,
    required this.historyProvider,
    required SettingsProvider settings,
  }) {
    this.settings = settings;
    _loadData();
  }

  // When SettingsProvider changes → update precision, haptic, sound...
  void updateSettings(SettingsProvider newSettings) {
    settings = newSettings;
    notifyListeners();
  }

  // ===================== STATE =====================
  String expression = "";
  String previousResult = "";
  String errorMessage = "";
  bool isDegMode = true;

  double memoryValue = 0;
  bool hasMemory = false;

  String mode = "basic";
  String programmerBase = "DEC";

  final CalculatorLogic logic = CalculatorLogic();

  // ===================== INIT =====================
  Future<void> _loadData() async {
    mode = await storage.loadCalculatorMode();
    isDegMode = await storage.loadAngleMode();
    final mem = await storage.loadMemory();

    memoryValue = mem["value"];
    hasMemory = mem["has"];

    notifyListeners();
  }

  // ===================== INPUT HANDLING =====================

  void handleTap(String value) {
    if (mode == "programmer") {
      _handleProgrammerInput(value);
      return;
    }

    if (value == "C") {
      expression = "";
      errorMessage = "";
      notifyListeners();
      return;
    }

    if (value == "CE") {
      if (expression.isNotEmpty) {
        expression = expression.substring(0, expression.length - 1);
      }
      notifyListeners();
      return;
    }

    if (value == "=") {
      calculate();
      return;
    }

    value = _mapButton(value);
    expression = logic.handleInput(expression, value);
    errorMessage = "";
    notifyListeners();
  }

  // ===================== CALCULATION =====================

  void calculate() {
    int open = "(".allMatches(expression).length;
    int close = ")".allMatches(expression).length;

    if (open > close) {
      expression += List.filled(open - close, ")").join();
    }

    final out = logic.calculateExpression(
      expression,
      isDegMode,
      precision: settings.precision,   // ← Step 6: Decimal precision
    );

    if (out.error.isNotEmpty) {
      errorMessage = out.error;
    } else {
      String before = expression;

      previousResult = out.result;
      expression = out.result;

      historyProvider.addHistory(before, out.result);
    }

    notifyListeners();
  }

  // ===================== PROGRAMMER MODE =====================

  void _handleProgrammerInput(String v) {
    if (["BIN", "OCT", "DEC", "HEX"].contains(v)) {
      String old = programmerBase;
      programmerBase = v;

      if (expression.isNotEmpty) {
        expression = logic.convertBase(expression, v, old);
      }

      notifyListeners();
      return;
    }

    if (v == "=") {
      final out = logic.calculateProgrammer(expression, programmerBase);

      if (out.error.isNotEmpty) {
        errorMessage = out.error;
      } else {
        previousResult = out.result;
        expression = out.result;
      }
      notifyListeners();
      return;
    }

    if (v == "C") {
      expression = "";
      notifyListeners();
      return;
    }

    if (v == "CE") {
      if (expression.isNotEmpty) {
        expression = expression.substring(0, expression.length - 1);
      }
      notifyListeners();
      return;
    }

    if (RegExp(r'^[A-F]$').hasMatch(v)) {
      if (programmerBase == "HEX") {
        expression += v;
        notifyListeners();
      }
      return;
    }

    if (["AND", "OR", "XOR", "NOT", "<<", ">>"].contains(v)) {
      expression += " $v ";
      notifyListeners();
      return;
    }

    expression += v;
    notifyListeners();
  }

  // ===================== MAPPING =====================
  String _mapButton(String v) {
    if (v == "sin") return "sin(";
    if (v == "cos") return "cos(";
    if (v == "tan") return "tan(";
    if (v == "Ln") return "ln(";
    if (v == "log") return "log(";
    if (v == "√") return "sqrt(";
    if (v == "x²") return "^2";
    if (v == "%") return "*0.01";
    return v;
  }

  // ===================== MODE =====================
  void changeMode(String newMode) {
    mode = newMode;

    if (mode != "programmer") {
      programmerBase = "DEC";
    }

    storage.saveCalculatorMode(mode);
    notifyListeners();
  }

  void setAngleMode(bool isDeg) {
    isDegMode = isDeg;
    storage.saveAngleMode(isDeg);
    notifyListeners();
  }

  // ===================== HISTORY / MEMORY =====================

  void restoreExpression(String exp) {
    expression = exp;
    notifyListeners();
  }

  void memoryAdd() {
    double v = double.tryParse(expression) ?? 0;
    memoryValue += v;
    hasMemory = true;

    storage.saveMemory(memoryValue, hasMemory);
    notifyListeners();
  }

  void memorySubtract() {
    double v = double.tryParse(expression) ?? 0;
    memoryValue -= v;
    hasMemory = true;

    storage.saveMemory(memoryValue, hasMemory);
    notifyListeners();
  }

  void memoryRecall() {
    expression = memoryValue.toString();
    previousResult = expression;
    hasMemory = true;
    notifyListeners();
  }

  void memoryClear() {
    memoryValue = 0;
    hasMemory = false;

    storage.saveMemory(memoryValue, hasMemory);
    notifyListeners();
  }
}
