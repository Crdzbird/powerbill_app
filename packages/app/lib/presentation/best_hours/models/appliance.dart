import 'dart:convert';

import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:equatable/equatable.dart';

/// Something to run, and what running it costs.
///
/// One type for the five the app ships and for the ones somebody adds. Best
/// hours does the same arithmetic either way, and a sealed pair would have
/// meant two of every branch for no difference in behaviour.
///
/// The five carry no name of their own, because theirs is a translated word:
/// storing an English one would show "Washing machine" to somebody reading the
/// app in Basque. A custom appliance carries the name that was typed, which is
/// nobody's to translate.
final class Appliance extends Equatable {
  const Appliance({
    required this.name,
    required this.duration,
    required this.watts,
    this.preset,
  });

  /// One of the five the app ships.
  Appliance.of(AppliancePreset preset)
    : this(
        name: '',
        duration: preset.duration,
        watts: preset.watts,
        preset: preset,
      );

  /// Reads one back, or null when the text is not one of ours.
  ///
  /// Null rather than an exception: this parses whatever the preference file
  /// holds, which after a half-written change or a downgrade is not guaranteed
  /// to be anything. One unreadable entry then drops itself instead of taking
  /// the rest of somebody's list with it.
  static Appliance? parse(String stored) {
    final decoded = _decode(stored);
    if (decoded is! Map<String, Object?>) return null;
    final name = decoded['name'];
    final watts = decoded['watts'];
    final minutes = decoded['minutes'];
    if (name is! String || watts is! int || minutes is! int) return null;
    if (name.trim().isEmpty || watts <= 0 || minutes <= 0) return null;
    return Appliance(
      name: name,
      duration: Duration(minutes: minutes),
      watts: watts,
    );
  }

  /// The name that was typed. Empty for the five, whose name is a word in
  /// whatever language the app is being read in.
  final String name;

  /// How long the load runs. This is what the window search is driven by.
  final Duration duration;

  /// Average draw in watts, for the cost estimate only.
  final int watts;

  /// Which of the five this is, or null when somebody added it.
  final AppliancePreset? preset;

  /// Whether this one belongs to the person rather than to the app.
  bool get isCustom => preset == null;

  /// What the app opens on.
  static final Appliance initial = Appliance.of(AppliancePreset.initial);

  /// The five, in the order they are offered.
  static final List<Appliance> presets = [
    for (final preset in AppliancePreset.values) Appliance.of(preset),
  ];

  /// Written back exactly as [parse] reads it.
  String toJson() => jsonEncode({
    'name': name,
    'watts': watts,
    'minutes': duration.inMinutes,
  });

  static Object? _decode(String stored) {
    try {
      return jsonDecode(stored);
    } on FormatException {
      return null;
    }
  }

  @override
  List<Object?> get props => [name, duration, watts, preset];
}
