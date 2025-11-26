class CalculatorSettings {
  int decimalPrecision;
  bool angleMode; // true = DEG, false = RAD
  bool hapticFeedback;
  bool soundEffects;

  CalculatorSettings({
    this.decimalPrecision = 4,
    this.angleMode = true,
    this.hapticFeedback = true,
    this.soundEffects = false,
  });

  CalculatorSettings copyWith({
    int? decimalPrecision,
    bool? angleMode,
    bool? hapticFeedback,
    bool? soundEffects,
  }) {
    return CalculatorSettings(
      decimalPrecision: decimalPrecision ?? this.decimalPrecision,
      angleMode: angleMode ?? this.angleMode,
      hapticFeedback: hapticFeedback ?? this.hapticFeedback,
      soundEffects: soundEffects ?? this.soundEffects,
    );
  }

  Map<String, dynamic> toJson() => {
        "decimalPrecision": decimalPrecision,
        "angleMode": angleMode,
        "hapticFeedback": hapticFeedback,
        "soundEffects": soundEffects,
      };

  static CalculatorSettings fromJson(Map<String, dynamic> json) {
    return CalculatorSettings(
      decimalPrecision: json["decimalPrecision"] ?? 4,
      angleMode: json["angleMode"] ?? true,
      hapticFeedback: json["hapticFeedback"] ?? true,
      soundEffects: json["soundEffects"] ?? false,
    );
  }
}
