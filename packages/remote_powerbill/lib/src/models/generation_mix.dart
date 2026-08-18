import 'package:equatable/equatable.dart';

/// What the country's electricity was made from, for one day.
///
/// ## A day, not an hour
///
/// REData publishes these series at daily granularity only. The backend
/// measured every hourly request answering 400, on recent and on year-old
/// dates, with and without the geographic parameters that do make the demand
/// series hourly, and says so in the endpoint's own documentation.
///
/// Nothing here can rank the hours of a day against each other. This app must
/// not use it to name a greenest hour, because that answer does not exist and
/// inventing one would be worse than not offering it.
final class GenerationMix extends Equatable {
  const GenerationMix({
    this.localDate = '',
    this.renewableShare = 0,
    this.renewableShareLabel = '',
    this.co2GramsPerKwh = 0,
    this.co2GramsPerKwhLabel = '',
    this.publisher = '',
  });

  /// Reads one out of the envelope's `data` object.
  factory GenerationMix.fromMap(Map<String, dynamic>? json) {
    if (json == null) return const GenerationMix();
    return GenerationMix(
      localDate: json['local_date'] as String? ?? '',
      renewableShare: _number(json['renewable_share']),
      renewableShareLabel: json['renewable_share_label'] as String? ?? '',
      co2GramsPerKwh: _number(json['co2_grams_per_kwh']),
      co2GramsPerKwhLabel: json['co2_grams_per_kwh_label'] as String? ?? '',
      publisher: json['publisher'] as String? ?? '',
    );
  }

  /// The generation day, `yyyy-MM-dd`. A date, not a moment.
  final String localDate;

  /// The renewable fraction, 0 to 1, and the same already rendered as a
  /// percentage in the requested language.
  ///
  /// A double rather than a Decimal, unlike every price in this app. It is a
  /// ratio used to size a bar and pick a word, never money, and it is never
  /// added to anything.
  final double renewableShare;
  final String renewableShareLabel;

  /// The day's average carbon intensity of grid electricity, and its label.
  final double co2GramsPerKwh;
  final String co2GramsPerKwhLabel;

  /// Where the day came from. Deliberately not a price source code: this is
  /// not a price series and `/api/sources` will never list it.
  final String publisher;

  /// Whether this holds a real day rather than the empty placeholder.
  bool get isEmpty => localDate.isEmpty;

  /// Numbers arrive as JSON numbers here, not as the exact decimal strings
  /// prices use, so a plain read with a safe fallback is right.
  static double _number(Object? value) => switch (value) {
    final num typed => typed.toDouble(),
    final String typed => double.tryParse(typed) ?? 0,
    _ => 0,
  };

  @override
  List<Object?> get props => [
    localDate,
    renewableShare,
    renewableShareLabel,
    co2GramsPerKwh,
    co2GramsPerKwhLabel,
    publisher,
  ];
}
