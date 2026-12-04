part of 'compare_cubit.dart';

/// One series paired with its aggregates for the day.
final class SourceComparison extends Equatable {
  const SourceComparison({required this.stats, this.source, this.sameAs});

  /// The series' catalogue entry, when the catalogue call succeeded.
  final PriceSource? source;

  /// The day's aggregates; null values mean nothing was published.
  final PriceStats stats;

  /// The name of the default series when this one published the same day,
  /// so two identical cards say why they are identical.
  final String? sameAs;

  /// The series code, from the catalogue or the stats row.
  String get code => source?.code ?? stats.source;

  /// The display name, or the code. Never translated: it is a proper noun.
  String get name =>
      (source?.name.isNotEmpty ?? false) ? source!.name : stats.source;

  /// The unit to print, with the euro sign rather than the ISO code the
  /// catalogue sends, and the price unit when it sends only the currency.
  String get unit {
    final unit = source?.unit ?? '';
    return unit.contains('/') ? unit.replaceAll('EUR', '€') : '€/kWh';
  }

  /// Whether the figures carry tax. Only a regulated tariff does; the
  /// wholesale market is a price before anybody's tax.
  bool get includesTax => stats.withTax.average != null;

  /// Cheapest, average and dearest, with tax whenever the server sent it.
  Decimal? get low => includesTax ? stats.withTax.min : stats.min;
  Decimal? get average => includesTax ? stats.withTax.average : stats.average;
  Decimal? get high => includesTax ? stats.withTax.max : stats.max;

  /// Whether this is wholesale. From `kind`, never [kindLabel], which moves
  /// with the language and so would match in exactly one of them.
  bool get isWholesale => source?.isWholesale ?? false;

  /// `kind` translated; empty until the catalogue loads.
  String get kindLabel => source?.kindLabel ?? '';

  /// Whether omitting `?source=` picks this series.
  bool get isDefault => source?.isDefault ?? false;

  /// Whether this series published the same day as [other], to the
  /// precision a card prints.
  bool matches(SourceComparison other) {
    final mine = average;
    final theirs = other.average;
    if (other == this || mine == null || theirs == null) return false;
    if (low != other.low) return false;
    return high == other.high &&
        (mine - theirs).abs() < Decimal.parse('0.0005');
  }

  /// This comparison, marked as matching the series called [name].
  SourceComparison alike(String name) =>
      SourceComparison(stats: stats, source: source, sameAs: name);

  @override
  List<Object?> get props => [source, stats, sameAs];
}
