enum Severity {
  mild(0.25),
  moderate(0.5),
  strong(0.75),
  complete(1);

  const Severity(this.factor);

  factory Severity.fromName(String? name) =>
      Severity.values.firstWhere(
        (element) => element.name == name,
        orElse: () => Severity.complete,
      );

  /// Attempts to map a continuous factor (0.0–1.0) to the nearest
  /// discrete [Severity] level.
  factory Severity.fromFactor(double factor) {
    if (factor <= 0.375) return Severity.mild;
    if (factor <= 0.625) return Severity.moderate;
    if (factor <= 0.875) return Severity.strong;
    return Severity.complete;
  }

  final double factor;

  /// Human-readable label for display.
  String get displayName => switch (this) {
    mild => 'Mild',
    moderate => 'Moderate',
    strong => 'Strong',
    complete => 'Complete',
  };

  /// Percentage string (e.g., "25%").
  String get percentage => '${(factor * 100).round()}%';

  /// Whether this is the mildest level.
  bool get isMild => this == mild;

  /// Whether this is the strongest level.
  bool get isComplete => this == complete;

  /// The next stronger severity, or `null` if already [complete].
  Severity? get stronger => switch (this) {
    mild => moderate,
    moderate => strong,
    strong => complete,
    complete => null,
  };

  /// The next weaker severity, or `null` if already [mild].
  Severity? get weaker => switch (this) {
    mild => null,
    moderate => mild,
    strong => moderate,
    complete => strong,
  };
}
