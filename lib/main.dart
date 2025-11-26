import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/theme_provider.dart';
import 'providers/history_provider.dart';
import 'providers/calculator_provider.dart';
import 'providers/settings_provider.dart';

import 'services/storage_service.dart';

import 'screens/calculator_screen.dart';
import 'screens/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = StorageService();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeProvider()..loadTheme(),
        ),
        ChangeNotifierProvider(
          create: (_) => SettingsProvider()..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => HistoryProvider()..load(),
        ),

        ChangeNotifierProxyProvider2<HistoryProvider, SettingsProvider,
            CalculatorProvider>(
          create: (context) {
            final hist = context.read<HistoryProvider>();
            final sett = context.read<SettingsProvider>();

            return CalculatorProvider(
              storage: storage,
              historyProvider: hist,
              settings: sett,
            );
          },
          update: (context, hist, sett, previous) {
            previous!.updateSettings(sett);
            return previous;
          },
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: theme.lightTheme,
      darkTheme: theme.darkTheme,
      themeMode: theme.themeMode,

      home: const CalculatorScreen(),

      routes: {
        "/settings": (_) => const SettingsScreen(),
      },
    );
  }
}
