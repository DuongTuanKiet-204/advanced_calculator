import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/calculator_provider.dart';
import '../providers/history_provider.dart';

import '../widgets/display_area.dart';
import '../widgets/button_grid.dart';
import '../widgets/mode_selector.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();
    final history = context.watch<HistoryProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculator"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.black),
            onPressed: () => Navigator.pushNamed(context, "/settings"),
          ),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [

            // MODE SELECTOR
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 4),
              child: ModeSelector(
                mode: calc.mode,
                onModeChanged: calc.changeMode,
              ),
            ),

            // DISPLAY FIXED HEIGHT — NO OVERFLOW EVER
            SizedBox(
              height: 190,
              child: DisplayArea(
                expression: calc.expression,
                result: calc.previousResult,
                error: calc.errorMessage,
                isDeg: calc.isDegMode,
                hasMemory: calc.hasMemory,
                history: history.recentItems,
                onHistorySelected: calc.restoreExpression,
              ),
            ),

            // BUTTON GRID, FULLY SCROLLABLE
            Expanded(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ButtonGrid(
                  mode: calc.mode,
                  onPressed: (value) {
                    if (value == "=") {
                      calc.calculate();
                      if (calc.previousResult.isNotEmpty &&
                          calc.errorMessage.isEmpty) {
                        history.addHistory(
                          calc.expression,
                          calc.previousResult,
                        );
                      }
                    } else {
                      calc.handleTap(value);
                    }
                  },
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
