class CalculatorSettings {
  final bool isDegMode;
  final bool hasMemory;
  final double memoryValue;
  final String themeMode; // "light" | "dark" | "system"
  final String calcMode;  // "basic" | "scientific" | "programmer"

  CalculatorSettings({
    required this.isDegMode,
    required this.hasMemory,
    required this.memoryValue,
    required this.themeMode,
    required this.calcMode,
  });

  Map<String, dynamic> toJson() {
    return {
      "isDegMode": isDegMode,
      "hasMemory": hasMemory,
      "memoryValue": memoryValue,
      "themeMode": themeMode,
      "calcMode": calcMode,
    };
  }

  factory CalculatorSettings.fromJson(Map<String, dynamic> json) {
    return CalculatorSettings(
      isDegMode: json["isDegMode"] ?? true,
      hasMemory: json["hasMemory"] ?? false,
      memoryValue: json["memoryValue"] ?? 0.0,
      themeMode: json["themeMode"] ?? "system",
      calcMode: json["calcMode"] ?? "basic",
    );
  }
}
