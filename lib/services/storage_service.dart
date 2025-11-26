import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/calculation_history.dart';

class StorageService {
  static const _keyHistory = "calc_history";
  static const _keyTheme = "theme_mode";
  static const _keyCalcMode = "calculator_mode";
  static const _keyMemoryValue = "memory_value";
  static const _keyHasMemory = "memory_flag";
  static const _keyAngleMode = "angle_mode";
  static const _keyPrecision = "precision";
  static const _keySound = "sound";
  static const _keyHaptic = "haptic";
  static const _keyHistorySize = "history_size";

  // --------------------------
  // HISTORY
  // --------------------------
  Future<void> saveHistory(List<CalculationHistory> data) async {
    final prefs = await SharedPreferences.getInstance();
    List<Map<String, dynamic>> jsonList =
        data.map((e) => e.toJson()).toList();
    prefs.setString(_keyHistory, jsonEncode(jsonList));
  }

  Future<List<CalculationHistory>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keyHistory);
    if (raw == null) return [];
    final List<dynamic> jsonList = jsonDecode(raw);
    return jsonList.map((e) => CalculationHistory.fromJson(e)).toList();
  }

  // --------------------------
  // THEME MODE
  // --------------------------
  Future<void> saveThemeMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_keyTheme, mode);
  }

  Future<String> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyTheme) ?? "system";
  }

  // --------------------------
  // CALCULATOR MODE (basic / scientific / programmer)
  // --------------------------
  Future<void> saveCalculatorMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_keyCalcMode, mode);
  }

  Future<String> loadCalculatorMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyCalcMode) ?? "basic";
  }

  // --------------------------
  // MEMORY
  // --------------------------
  Future<void> saveMemory(double value, bool has) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setDouble(_keyMemoryValue, value);
    prefs.setBool(_keyHasMemory, has);
  }

  Future<Map<String, dynamic>> loadMemory() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      "value": prefs.getDouble(_keyMemoryValue) ?? 0.0,
      "has": prefs.getBool(_keyHasMemory) ?? false,
    };
  }

  // --------------------------
  // ANGLE MODE (DEG/RAD)
  // --------------------------
  Future<void> saveAngleMode(bool isDeg) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_keyAngleMode, isDeg);
  }

  Future<bool> loadAngleMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyAngleMode) ?? true;
  }

  // --------------------------
  // SETTINGS (PRECISION, SOUND, HAPTIC)
  // --------------------------
  Future<void> savePrecision(int p) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt(_keyPrecision, p);
  }

  Future<int> loadPrecision() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyPrecision) ?? 2;
  }

  Future<void> saveSound(bool v) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_keySound, v);
  }

  Future<bool> loadSound() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keySound) ?? true;
  }

  Future<void> saveHaptic(bool v) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_keyHaptic, v);
  }

  Future<bool> loadHaptic() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyHaptic) ?? true;
  }

  Future<void> saveHistorySize(int size) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt(_keyHistorySize, size);
  }

  Future<int> loadHistorySize() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyHistorySize) ?? 50;
  }
}
