enum DaltonismEnum {
  none('none'),
  protanomaly('protanomaly'),
  deuteranomaly('deuteranomaly'),
  tritanomaly('tritanomaly'),
  protanopia('protanopia'),
  deuteranopia('deuteranopia'),
  tritanopia('tritanopia'),
  achromatopsia('achromatopsia'),
  achromatomaly('achromatomaly');

  const DaltonismEnum(this.type);

  factory DaltonismEnum.fromId(String? id) =>
      DaltonismEnum.values.firstWhere(
        (element) => element.type == id,
        orElse: () => DaltonismEnum.none,
      );

  final String type;

  // -- Display --

  String get displayName => switch (this) {
    none => 'Normal Vision',
    protanomaly => 'Protanomaly (Red-weak)',
    deuteranomaly => 'Deuteranomaly (Green-weak)',
    tritanomaly => 'Tritanomaly (Blue-weak)',
    protanopia => 'Protanopia (Red-blind)',
    deuteranopia => 'Deuteranopia (Green-blind)',
    tritanopia => 'Tritanopia (Blue-blind)',
    achromatopsia => 'Achromatopsia (Monochrome)',
    achromatomaly => 'Achromatomaly (Partial monochrome)',
  };

  String get shortName => switch (this) {
    none => 'None',
    protanomaly => 'Protan (weak)',
    deuteranomaly => 'Deutan (weak)',
    tritanomaly => 'Tritan (weak)',
    protanopia => 'Protan (full)',
    deuteranopia => 'Deutan (full)',
    tritanopia => 'Tritan (full)',
    achromatopsia => 'Achromat',
    achromatomaly => 'Achromat (partial)',
  };

  String get description => switch (this) {
    none => 'No color vision deficiency.',
    protanomaly => 'Reduced sensitivity to red light. '
        'Reds may appear darker and less vivid.',
    deuteranomaly => 'Reduced sensitivity to green light. '
        'The most common form of color vision deficiency.',
    tritanomaly => 'Reduced sensitivity to blue light. '
        'Blues and yellows may be difficult to distinguish.',
    protanopia => 'Complete inability to perceive red light. '
        'Reds appear as dark shades of brown or gray.',
    deuteranopia => 'Complete inability to perceive green light. '
        'Greens and reds are indistinguishable.',
    tritanopia => 'Complete inability to perceive blue light. '
        'Blues and greens are confused, yellows appear as pink.',
    achromatopsia => 'Total color blindness. '
        'Only shades of gray are perceived.',
    achromatomaly => 'Partial total color blindness. '
        'Very limited color perception with reduced saturation.',
  };

  // -- Classification --

  /// Whether this is an anomalous (partial) deficiency.
  bool get isAnomalous => switch (this) {
    protanomaly ||
    deuteranomaly ||
    tritanomaly ||
    achromatomaly => true,
    _ => false,
  };

  /// Whether this is a complete (total) deficiency.
  bool get isComplete => switch (this) {
    protanopia ||
    deuteranopia ||
    tritanopia ||
    achromatopsia => true,
    _ => false,
  };

  /// Whether this affects the red-green axis.
  bool get isRedGreen => switch (this) {
    protanomaly ||
    protanopia ||
    deuteranomaly ||
    deuteranopia => true,
    _ => false,
  };

  /// Whether this affects the blue-yellow axis.
  bool get isBlueYellow => switch (this) {
    tritanomaly || tritanopia => true,
    _ => false,
  };

  /// Whether this is a monochromacy type.
  bool get isMonochromacy => switch (this) {
    achromatopsia || achromatomaly => true,
    _ => false,
  };

  /// Whether any deficiency is selected (not [none]).
  bool get isActive => this != none;

  // -- Cone type --

  /// The photoreceptor cone(s) affected by this deficiency.
  ConeType get affectedCone => switch (this) {
    none => ConeType.none,
    protanomaly || protanopia => ConeType.longWave,
    deuteranomaly || deuteranopia => ConeType.mediumWave,
    tritanomaly || tritanopia => ConeType.shortWave,
    achromatopsia || achromatomaly => ConeType.all,
  };

  // -- Prevalence --

  /// Approximate population prevalence (male, combined ethnicities).
  double get prevalenceMale => switch (this) {
    none => 0.92,
    protanomaly => 0.01,
    deuteranomaly => 0.05,
    tritanomaly => 0.0001,
    protanopia => 0.01,
    deuteranopia => 0.01,
    tritanopia => 0.001,
    achromatopsia => 0.00003,
    achromatomaly => 0.00001,
  };

  /// Approximate population prevalence (female).
  double get prevalenceFemale => switch (this) {
    none => 0.995,
    protanomaly => 0.001,
    deuteranomaly => 0.004,
    tritanomaly => 0.0001,
    protanopia => 0.001,
    deuteranopia => 0.001,
    tritanopia => 0.001,
    achromatopsia => 0.00003,
    achromatomaly => 0.00001,
  };

  // -- Navigation --

  /// The corresponding complete deficiency for an anomalous type,
  /// or the anomalous variant for a complete type.
  DaltonismEnum? get counterpart => switch (this) {
    protanomaly => protanopia,
    protanopia => protanomaly,
    deuteranomaly => deuteranopia,
    deuteranopia => deuteranomaly,
    tritanomaly => tritanopia,
    tritanopia => tritanomaly,
    achromatopsia => achromatomaly,
    achromatomaly => achromatopsia,
    none => null,
  };

  /// All deficiency types that share the same affected axis.
  List<DaltonismEnum> get relatedTypes => switch (this) {
    none => const [],
    protanomaly ||
    protanopia => const [protanomaly, protanopia],
    deuteranomaly ||
    deuteranopia => const [deuteranomaly, deuteranopia],
    tritanomaly ||
    tritanopia => const [tritanomaly, tritanopia],
    achromatopsia ||
    achromatomaly => const [achromatopsia, achromatomaly],
  };

  // -- Filtering --

  /// All anomalous (partial) types.
  static const List<DaltonismEnum> anomalousTypes = [
    protanomaly,
    deuteranomaly,
    tritanomaly,
    achromatomaly,
  ];

  /// All complete (total) types.
  static const List<DaltonismEnum> completeTypes = [
    protanopia,
    deuteranopia,
    tritanopia,
    achromatopsia,
  ];

  /// All red-green deficiency types.
  static const List<DaltonismEnum> redGreenTypes = [
    protanomaly,
    protanopia,
    deuteranomaly,
    deuteranopia,
  ];

  /// All blue-yellow deficiency types.
  static const List<DaltonismEnum> blueYellowTypes = [
    tritanomaly,
    tritanopia,
  ];

  /// All active deficiency types (excludes [none]).
  static const List<DaltonismEnum> activeTypes = [
    protanomaly,
    deuteranomaly,
    tritanomaly,
    protanopia,
    deuteranopia,
    tritanopia,
    achromatopsia,
    achromatomaly,
  ];
}

/// Photoreceptor cone types in the human eye.
enum ConeType {
  /// No specific cone (normal vision).
  none,

  /// L-cone (long wavelength / red).
  longWave,

  /// M-cone (medium wavelength / green).
  mediumWave,

  /// S-cone (short wavelength / blue).
  shortWave,

  /// All cones affected (monochromacy).
  all,
}
