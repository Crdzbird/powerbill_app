import 'package:equatable/equatable.dart';

/// One price series available from `GET /api/sources`.
///
/// ```json
/// {
///   "code": "ree_pvpc",
///   "name": "PVPC (Red Electrica REData)",
///   "kind": "regulated",
///   "unit": "EUR/kWh",
///   "is_default": true
/// }
/// ```
final class PriceSource extends Equatable {
  const PriceSource({
    this.code = '',
    this.name = '',
    this.kind = '',
    this.kindLabel = '',
    this.unit = 'EUR/kWh',
    this.isDefault = false,
  });

  /// Builds a [PriceSource] from one decoded row of the `data` array.
  factory PriceSource.fromMap(Map<String, dynamic>? json) {
    if (json == null) return const PriceSource();
    return PriceSource(
      code: json['code'] as String? ?? '',
      name: json['name'] as String? ?? '',
      kind: json['kind'] as String? ?? '',
      kindLabel: json['kind_label'] as String? ?? '',
      unit: json['unit'] as String? ?? 'EUR/kWh',
      isDefault: json['is_default'] as bool? ?? false,
    );
  }

  /// The stable identifier passed as `?source=`.
  final String code;

  /// The human-readable series name.
  final String name;

  /// `regulated` or `wholesale`.
  final String kind;

  /// [kind] translated for display, e.g. `Regulada`.
  ///
  /// Show this and switch on [kind]. Never the other way round: the label's
  /// text changes with the language, so branching on it works in exactly one.
  final String kindLabel;

  /// The display unit, consistently `"EUR/kWh"`.
  ///
  /// **Use this, not the row-level `currency`.** That field is inconsistent
  /// across sources — `"eur"` for the API-backed ones, `"€/kWh"` for the
  /// scraped one — and is a known backend wart.
  final String unit;

  /// Whether omitting `?source=` selects this series. True for `ree_pvpc`.
  final bool isDefault;

  /// Whether this series is published on sub-hourly intervals.
  ///
  /// `omie_spot` publishes 96 rows a day at 15-minute resolution. Pass
  /// `resolution: hourly` to collapse it to 24 time-weighted values.
  bool get isWholesale => kind == 'wholesale';

  /// Whether this series should be offered to the user as a choice.
  ///
  /// `tarifaluzhora_pvpc` is the legacy scraped feed, kept only as a
  /// cross-check against `ree_pvpc` and rounded to four decimals. It must not
  /// appear as a user-facing option.
  bool get isUserSelectable => code != 'tarifaluzhora_pvpc';

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [code, name, kind, kindLabel, unit, isDefault];
}
