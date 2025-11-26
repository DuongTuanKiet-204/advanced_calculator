enum CalculatorMode {
  basic,
  scientific,
  programmer,
}

CalculatorMode modeFromString(String value) {
  switch (value) {
    case "scientific":
      return CalculatorMode.scientific;
    case "programmer":
      return CalculatorMode.programmer;
    default:
      return CalculatorMode.basic;
  }
}

String modeToString(CalculatorMode mode) {
  switch (mode) {
    case CalculatorMode.scientific:
      return "scientific";
    case CalculatorMode.programmer:
      return "programmer";
    default:
      return "basic";
  }
}
