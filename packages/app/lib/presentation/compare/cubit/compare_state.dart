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

  /// The day's aggregates. `min`/`max`/`average` may be null, which means the
  /// series published nothing — not that it was free.
  final PriceStats stats;

  /// The series code, from the catalogue or from the stats row itself.
  String get code => source?.code ?? stats.source;

  /// The display name, falling back to the code.
  String get name =>
      (source?.name.isNotEmpty ?? false) ? source!.name : stats.source;

  /// The unit to print.
  ///
  /// Comes from the catalogue, never from the row-level `currency`, which is
  /// `"eur"` for the API-backed sources and `"€/kWh"` for the scraped one.
  String get unit => source?.unit ?? 'EUR/kWh';

  /// Whether this is the wholesale market rather than a regulated tariff.
  bool get isWholesale => source?.isWholesale ?? false;

  /// Whether omitting `?source=` selects this series.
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
  /// `tarifaluzhora_pvpc` is filtered out: it is the legacy scraped feed kept
  /// only as a cross-check against `ree_pvpc`, rounded to four decimals, and
  /// must not appear as a user-facing option.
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
