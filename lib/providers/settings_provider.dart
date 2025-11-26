import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  int precision = 4;
  bool haptic = false;
  bool sound = false;
  int historySize = 50;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();

    precision = prefs.getInt("precision") ?? 4;
    haptic = prefs.getBool("haptic") ?? false;
    sound = prefs.getBool("sound") ?? false;
    historySize = prefs.getInt("history_size") ?? 50;

    notifyListeners();
  }

  Future<void> setPrecision(int v) async {
    precision = v;
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt("precision", v);
    notifyListeners();
  }

  Future<void> setHaptic(bool v) async {
    haptic = v;
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("haptic", v);
    notifyListeners();
  }

  Future<void> setSound(bool v) async {
    sound = v;
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("sound", v);
    notifyListeners();
  }

  Future<void> setHistorySize(int v) async {
    historySize = v;
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt("history_size", v);
    notifyListeners();
  }
}
