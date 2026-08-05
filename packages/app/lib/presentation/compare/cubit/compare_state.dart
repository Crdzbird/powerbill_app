part of 'compare_cubit.dart';

sealed class CompareState extends Equatable {
  const CompareState();

  @override
  List<Object?> get props => [];
}

final class CompareLoading extends CompareState {
  const CompareLoading();
}

/// One series paired with its aggregates for the day.
final class SourceComparison extends Equatable {
  const SourceComparison({required this.stats, this.source});

  /// The series' catalogue entry, when the catalogue call succeeded.
  final PriceSource? source;

  /// The day's aggregates; null values mean nothing was published.
  final PriceStats stats;

  /// The series code, from the catalogue or the stats row.
  String get code => source?.code ?? stats.source;

  /// The display name, or the code. Never translated: it is a proper noun.
  String get name =>
      (source?.name.isNotEmpty ?? false) ? source!.name : stats.source;

  /// The unit to print. From the catalogue, never the row-level `currency`
  /// — `"eur"` for API sources and `"€/kWh"` for the scraped one.
  String get unit => source?.unit ?? 'EUR/kWh';

  /// Whether this is wholesale. From `kind`, never [kindLabel] — that text
  /// moves with the language, so it would match in exactly one of them.
  bool get isWholesale => source?.isWholesale ?? false;

  /// `kind` translated; empty until the catalogue loads.
  String get kindLabel => source?.kindLabel ?? '';

  /// Whether omitting `?source=` picks this series.
  bool get isDefault => source?.isDefault ?? false;

  @override
  List<Object?> get props => [source, stats];
}

final class CompareLoaded extends CompareState {
  const CompareLoaded({
    required this.localDate,
    this.sources = const [],
    this.stats = const [],
  });

  /// The day being compared, as `yyyy-MM-dd`.
  final String localDate;

  /// The catalogue from `GET /api/sources`.
  final List<PriceSource> sources;

  /// Per-source aggregates from `GET /api/prices/compare`.
  final List<PriceStats> stats;

  /// The series worth showing, joined to their catalogue entries.
  ///
  /// `tarifaluzhora_pvpc` is filtered out: the legacy scraped feed, kept only
  /// as a cross-check against `ree_pvpc` and rounded to four decimals.
  List<SourceComparison> get comparisons {
    final byCode = {for (final source in sources) source.code: source};
    final rows = <SourceComparison>[];
    for (final row in stats) {
      final source = byCode[row.source];
      if (source != null && !source.isUserSelectable) continue;
      rows.add(SourceComparison(source: source, stats: row));
    }
    // Regulated first — it is what most people actually pay.
    rows.sort((a, b) {
      if (a.isWholesale == b.isWholesale) return a.name.compareTo(b.name);
      return a.isWholesale ? 1 : -1;
    });
    return rows;
  }

  /// Whether any series published anything at all for this day.
  bool get hasAnyData => comparisons.any((c) => c.stats.hasData);

  @override
  List<Object?> get props => [localDate, sources, stats];
}

final class CompareError extends CompareState {
  const CompareError(this.error);

  /// The failure. Branch on `error.code`, never on `error.message`.
  final ApiError error;

  /// Whether this was a bad request rather than a transient failure.
  bool get isUserError => error.isUserError;

  @override
  List<Object?> get props => [error];
}
