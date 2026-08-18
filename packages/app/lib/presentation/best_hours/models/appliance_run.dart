import 'dart:convert';

import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';

/// One time somebody actually ran something when the app said to.
///
/// The only record in this app of a decision rather than a price. A web page
/// can tell anybody what electricity costs; it cannot tell one household what
/// last month's washing came to, because it was never told what they ran.
final class ApplianceRun extends Equatable {
  const ApplianceRun({
    required this.name,
    required this.preset,
    required this.startsAt,
    required this.cost,
    required this.saved,
    required this.localDate,
  });

  /// Reads one back, or null when the text is not one of ours. One unreadable
  /// entry then drops itself rather than taking a month of runs with it.
  static ApplianceRun? parse(String stored) {
    final decoded = _decode(stored);
    if (decoded is! Map<String, Object?>) return null;
    final startsAt = decoded['s'];
    final cost = Decimal.tryParse('${decoded['c']}');
    final saved = Decimal.tryParse('${decoded['v']}');
    final localDate = decoded['d'];
    if (startsAt is! int || cost == null || saved == null) return null;
    if (localDate is! String || localDate.isEmpty) return null;
    return ApplianceRun(
      name: decoded['n'] as String? ?? '',
      preset: _preset(decoded['p']),
      startsAt: DateTime.fromMillisecondsSinceEpoch(startsAt, isUtc: true),
      cost: cost,
      saved: saved,
      localDate: localDate,
    );
  }

  /// The typed name, or empty when this was one of the five.
  final String name;

  /// Which of the five, or null when it was somebody's own.
  final AppliancePreset? preset;

  /// When the window this was run in opened.
  final DateTime startsAt;

  /// What it came to, and what running at the day's worst slot would have
  /// added on top. Both exact, both stored as the strings they were computed
  /// to.
  final Decimal cost;
  final Decimal saved;

  /// The tariff day, so a month can be totalled without consulting a zone.
  final String localDate;

  /// The appliance this was, enough of it to name on screen. Rebuilt rather
  /// than stored whole, because the five are named by the language the app is
  /// read in, and a frozen English word would still say "Washing machine" to
  /// somebody reading the log in Basque a month later.
  Appliance get appliance => preset == null
      ? Appliance(name: name, duration: Duration.zero, watts: 0)
      : Appliance.of(preset!);

  /// Whether this run belongs to the month [day] is in, e.g. `2026-08`.
  bool inMonth(String day) => localDate.startsWith(day);

  /// Written back exactly as [parse] reads it.
  String toJson() => jsonEncode({
    'n': name,
    'p': preset?.name,
    's': startsAt.toUtc().millisecondsSinceEpoch,
    'c': cost.toString(),
    'v': saved.toString(),
    'd': localDate,
  });

  static AppliancePreset? _preset(Object? stored) {
    for (final preset in AppliancePreset.values) {
      if (preset.name == stored) return preset;
    }
    return null;
  }

  static Object? _decode(String stored) {
    try {
      return jsonDecode(stored);
    } on FormatException {
      return null;
    }
  }

  @override
  List<Object?> get props => [name, preset, startsAt, cost, saved, localDate];
}
