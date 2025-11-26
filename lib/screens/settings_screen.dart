import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../providers/history_provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final history = context.watch<HistoryProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          const Text("Theme", style: TextStyle(fontSize: 18)),
          const SizedBox(height: 8),
          Row(
            children: [
              _themeButton(context, "Light", ThemeMode.light),
              const SizedBox(width: 8),
              _themeButton(context, "Dark", ThemeMode.dark),
              const SizedBox(width: 8),
              _themeButton(context, "System", ThemeMode.system),
            ],
          ),

          const SizedBox(height: 24),
          const Text("Decimal Precision"),

          DropdownButton<int>(
            value: settings.precision,
            items: List.generate(9, (i) => i + 2)
                .map((e) => DropdownMenuItem(value: e, child: Text("$e")))
                .toList(),
            onChanged: (v) {
              if (v != null) settings.setPrecision(v);
            },
          ),

          const SizedBox(height: 24),
          SwitchListTile(
            title: const Text("Haptic Feedback"),
            value: settings.haptic,
            onChanged: settings.setHaptic,
          ),

          SwitchListTile(
            title: const Text("Sound Effects"),
            value: settings.sound,
            onChanged: settings.setSound,
          ),

          const SizedBox(height: 24),
          const Text("History Size"),

          DropdownButton<int>(
            value: settings.historySize,
            items: const [
              DropdownMenuItem(value: 25, child: Text("25")),
              DropdownMenuItem(value: 50, child: Text("50")),
              DropdownMenuItem(value: 100, child: Text("100")),
            ],
            onChanged: (v) {
              if (v != null) settings.setHistorySize(v);
            },
          ),

          const SizedBox(height: 32),

          ElevatedButton(
            onPressed: () async {
              bool confirm = await showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text("Clear All History?"),
                  content: const Text("This action cannot be undone."),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text("Delete"),
                    ),
                  ],
                ),
              );
              if (confirm) {
                history.clear();
              }
            },
            child: const Text("Clear History"),
          ),
        ],
      ),
    );
  }

  Widget _themeButton(BuildContext context, String text, ThemeMode mode) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    return ElevatedButton(
      onPressed: () => themeProvider.setTheme(mode),
      child: Text(text),
    );
  }
}
