import 'dart:ui';

import 'package:daltonism/src/enum/daltonism_enum.dart';

/// A single plate in the color blindness detection test.
class TestPlate {
  const TestPlate({
    required this.id,
    required this.dotColor,
    required this.backgroundColor,
    required this.expectedAnswer,
    required this.confusedBy,
    this.description = '',
  });

  /// Unique identifier for this plate.
  final int id;

  /// The color of the figure/number dots.
  final Color dotColor;

  /// The background dot color.
  final Color backgroundColor;

  /// The correct answer a person with normal vision would give.
  final String expectedAnswer;

  /// The deficiency types that would cause confusion on this plate.
  final List<DaltonismEnum> confusedBy;

  /// Optional description of what the plate tests.
  final String description;
}

/// Result of running the full color blindness detection test.
class DetectionResult {
  const DetectionResult({
    required this.answers,
    required this.suggestedType,
    required this.confidence,
    required this.scores,
  });

  /// The user's answers mapped by plate ID.
  final Map<int, String> answers;

  /// The most likely color vision deficiency based on the answers.
  final DaltonismEnum suggestedType;

  /// Confidence level (0.0 – 1.0) in the suggestion.
  final double confidence;

  /// Score breakdown per deficiency type (higher = more likely).
  final Map<DaltonismEnum, double> scores;
}

/// Ishihara-style color blindness detection test.
///
/// Provides a set of test plates and an evaluation function. The actual
/// UI for rendering the plates should be built by the consuming app.
///
/// ```dart
/// final plates = ColorBlindnessTest.plates;
/// // ... show plates to user and collect answers ...
/// final result = ColorBlindnessTest.evaluate(answers);
/// print(result.suggestedType); // e.g., DaltonismEnum.deuteranopia
/// ```
abstract final class ColorBlindnessTest {
  /// The full set of test plates.
  ///
  /// Each plate uses color combinations that are confusable under
  /// specific deficiency types. The consuming app should render these
  /// as dot patterns (circles filled with [TestPlate.dotColor] forming
  /// a shape/number on a field of [TestPlate.backgroundColor] dots).
  static const plates = [
    // Protan/Deutan screening (red-green)
    TestPlate(
      id: 1,
      dotColor: Color(0xFFCC4125),
      backgroundColor: Color(0xFF93C47D),
      expectedAnswer: '12',
      confusedBy: [
        DaltonismEnum.protanopia,
        DaltonismEnum.protanomaly,
        DaltonismEnum.deuteranopia,
        DaltonismEnum.deuteranomaly,
      ],
      description: 'Red number on green background',
    ),
    TestPlate(
      id: 2,
      dotColor: Color(0xFF38761D),
      backgroundColor: Color(0xFFE06666),
      expectedAnswer: '8',
      confusedBy: [
        DaltonismEnum.protanopia,
        DaltonismEnum.protanomaly,
        DaltonismEnum.deuteranopia,
        DaltonismEnum.deuteranomaly,
      ],
      description: 'Green number on red background',
    ),
    TestPlate(
      id: 3,
      dotColor: Color(0xFFFF6D01),
      backgroundColor: Color(0xFF6AA84F),
      expectedAnswer: '29',
      confusedBy: [
        DaltonismEnum.protanopia,
        DaltonismEnum.protanomaly,
        DaltonismEnum.deuteranopia,
        DaltonismEnum.deuteranomaly,
      ],
      description: 'Orange number on green background',
    ),

    // Protan-specific (red differentiation)
    TestPlate(
      id: 4,
      dotColor: Color(0xFFCC0000),
      backgroundColor: Color(0xFFBF9000),
      expectedAnswer: '5',
      confusedBy: [
        DaltonismEnum.protanopia,
        DaltonismEnum.protanomaly,
      ],
      description: 'Red number on yellow-brown background',
    ),
    TestPlate(
      id: 5,
      dotColor: Color(0xFF990000),
      backgroundColor: Color(0xFF45818E),
      expectedAnswer: '15',
      confusedBy: [
        DaltonismEnum.protanopia,
        DaltonismEnum.protanomaly,
      ],
      description: 'Dark red number on teal background',
    ),

    // Deutan-specific (green differentiation)
    TestPlate(
      id: 6,
      dotColor: Color(0xFF38761D),
      backgroundColor: Color(0xFFBF9000),
      expectedAnswer: '7',
      confusedBy: [
        DaltonismEnum.deuteranopia,
        DaltonismEnum.deuteranomaly,
      ],
      description: 'Green number on yellow-brown background',
    ),
    TestPlate(
      id: 7,
      dotColor: Color(0xFF274E13),
      backgroundColor: Color(0xFFA64D79),
      expectedAnswer: '45',
      confusedBy: [
        DaltonismEnum.deuteranopia,
        DaltonismEnum.deuteranomaly,
      ],
      description: 'Dark green number on purple background',
    ),

    // Tritan screening (blue-yellow)
    TestPlate(
      id: 8,
      dotColor: Color(0xFF3D85C6),
      backgroundColor: Color(0xFFF1C232),
      expectedAnswer: '6',
      confusedBy: [
        DaltonismEnum.tritanopia,
        DaltonismEnum.tritanomaly,
      ],
      description: 'Blue number on yellow background',
    ),
    TestPlate(
      id: 9,
      dotColor: Color(0xFF1155CC),
      backgroundColor: Color(0xFF6AA84F),
      expectedAnswer: '2',
      confusedBy: [
        DaltonismEnum.tritanopia,
        DaltonismEnum.tritanomaly,
      ],
      description: 'Blue number on green background',
    ),

    // Achromatopsia screening (saturation)
    TestPlate(
      id: 10,
      dotColor: Color(0xFFFF0000),
      backgroundColor: Color(0xFF808080),
      expectedAnswer: '3',
      confusedBy: [
        DaltonismEnum.achromatopsia,
        DaltonismEnum.achromatomaly,
      ],
      description: 'Red number on gray background (equal luminance)',
    ),
    TestPlate(
      id: 11,
      dotColor: Color(0xFF00CC00),
      backgroundColor: Color(0xFF808080),
      expectedAnswer: '16',
      confusedBy: [
        DaltonismEnum.achromatopsia,
        DaltonismEnum.achromatomaly,
      ],
      description: 'Green number on gray background (equal luminance)',
    ),
    TestPlate(
      id: 12,
      dotColor: Color(0xFF0000FF),
      backgroundColor: Color(0xFF707070),
      expectedAnswer: '9',
      confusedBy: [
        DaltonismEnum.achromatopsia,
        DaltonismEnum.achromatomaly,
      ],
      description: 'Blue number on gray background (equal luminance)',
    ),
  ];

  /// Evaluates user answers against the test plates and suggests the
  /// most likely color vision deficiency.
  ///
  /// [answers] maps plate IDs to the user's response (what they saw).
  /// An empty or `null` response is treated as "could not see".
  static DetectionResult evaluate(Map<int, String?> answers) {
    // Count missed plates per deficiency type
    final missedBy = <DaltonismEnum, int>{};
    final plateCountBy = <DaltonismEnum, int>{};

    for (final plate in plates) {
      for (final type in plate.confusedBy) {
        plateCountBy[type] = (plateCountBy[type] ?? 0) + 1;
      }

      final answer = answers[plate.id]?.trim();
      final missed =
          answer == null || answer.isEmpty || answer != plate.expectedAnswer;

      if (missed) {
        for (final type in plate.confusedBy) {
          missedBy[type] = (missedBy[type] ?? 0) + 1;
        }
      }
    }

    // Calculate scores (percentage of plates missed per type)
    final scores = <DaltonismEnum, double>{};
    for (final type in DaltonismEnum.values) {
      if (type == DaltonismEnum.none) {
        scores[type] = 0;
        continue;
      }
      final total = plateCountBy[type] ?? 0;
      final missed = missedBy[type] ?? 0;
      scores[type] = total > 0 ? missed / total : 0;
    }

    // Find the type with the highest score
    var bestType = DaltonismEnum.none;
    var bestScore = 0.0;
    for (final entry in scores.entries) {
      if (entry.value > bestScore) {
        bestScore = entry.value;
        bestType = entry.key;
      }
    }

    // If no plates were missed, the user has normal vision
    if (bestScore == 0) {
      return DetectionResult(
        answers: {
          for (final e in answers.entries) e.key: e.value ?? '',
        },
        suggestedType: DaltonismEnum.none,
        confidence: 1,
        scores: scores,
      );
    }

    return DetectionResult(
      answers: {for (final e in answers.entries) e.key: e.value ?? ''},
      suggestedType: bestType,
      confidence: bestScore,
      scores: scores,
    );
  }
}
