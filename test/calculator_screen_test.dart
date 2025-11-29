import 'package:flutter_test/flutter_test.dart';
import 'package:advanced_calculator/utils/calculator_logic.dart';

void main() {
  final logic = CalculatorLogic();

  group("Basic arithmetic operations", () {
    test("Addition", () {
      final out = logic.calculateExpression("5+3", true);
      expect(out.result, "8");
    });

    test("Subtraction", () {
      final out = logic.calculateExpression("10-4", true);
      expect(out.result, "6");
    });

    test("Multiplication", () {
      final out = logic.calculateExpression("6*7", true);
      expect(out.result, "42");
    });

    test("Division", () {
      final out = logic.calculateExpression("15/3", true);
      expect(out.result, "5");
    });
  });

  group("Order of operations (PEMDAS)", () {
    test("Without parentheses", () {
      final out = logic.calculateExpression("2+3*4", true);
      expect(out.result, "14");
    });

    test("With parentheses", () {
      final out = logic.calculateExpression("(2+3)*4", true);
      expect(out.result, "20");
    });
  });

  group("Scientific functions", () {
    test("sin(30)", () {
      final out = logic.calculateExpression("sin(30)", true);
      expect(out.result, "0.5");
    });

    test("Square root", () {
      final out = logic.calculateExpression("sqrt(16)", true);
      expect(out.result, "4");
    });
  });

  group("Edge cases", () {
    test("Divide by zero", () {
      final out = logic.calculateExpression("5/0", true);
      expect(out.error.isNotEmpty, true);
    });

    test("Invalid sqrt", () {
      final out = logic.calculateExpression("sqrt(-4)", true);
      expect(out.error.isNotEmpty, true);
    });
  });
}
