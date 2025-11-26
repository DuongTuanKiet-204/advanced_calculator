import 'package:flutter/material.dart';
import 'calculator_button.dart';

class ButtonGrid extends StatelessWidget {
  final String mode;
  final Function(String) onPressed;

  const ButtonGrid({
    super.key,
    required this.mode,
    required this.onPressed,
  });

  List<List<String>> get basicButtons {
    return [
      ["C", "CE", "%", "÷"],
      ["7", "8", "9", "×"],
      ["4", "5", "6", "-"],
      ["1", "2", "3", "+"],
      ["±", "0", ".", "="],
    ];
  }

  List<List<String>> get scientificButtons {
    return [
      ["2nd", "sin", "cos", "tan", "Ln", "log"],
      ["x²", "√", "x^x", "(", ")", "÷"],
      ["MC", "7", "8", "9", "C", "×"],
      ["MR", "4", "5", "6", "CE", "-"],
      ["M+", "1", "2", "3", "%", "+"],
      ["M-", "±", "0", ".", "π", "="],
    ];
  }

  List<List<String>> get programmerButtons {
    return [
      ["BIN", "OCT", "DEC", "HEX"],
      ["AND", "OR", "XOR", "NOT"],
      ["<<", ">>", "(", ")"],
      ["7", "8", "9", "÷"],
      ["4", "5", "6", "×"],
      ["1", "2", "3", "-"],
      ["0", "A", "B", "+"],
      ["C", "D", "E", "="],
    ];
  }

  List<List<String>> getLayout() {
    if (mode == "scientific") return scientificButtons;
    if (mode == "programmer") return programmerButtons;
    return basicButtons;
  }

  @override
  Widget build(BuildContext context) {
    final layout = getLayout();

    return Column(
      children: [
        for (var row in layout)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: row.map((label) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: CalculatorButton(
                      label: label,
                      onPressed: () => onPressed(label),
                      onLongPress:
                          label == "C" ? () => onPressed("CLEAR_ALL") : null,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}
