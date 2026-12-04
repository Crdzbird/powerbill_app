part of 'compare_cubit.dart';

sealed class CompareState extends Equatable {
  const CompareState();

  @override
  List<Object?> get props => [];
}

final class CompareLoading extends CompareState {
  const CompareLoading();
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
    final main = rows.where((row) => row.isDefault).firstOrNull;
    rows.sort((a, b) {
      if (a.isWholesale == b.isWholesale) return a.name.compareTo(b.name);
      return a.isWholesale ? 1 : -1;
    });
    if (main == null) return rows;
    return rows
        .map((row) => row.matches(main) ? row.alike(main.name) : row)
        .toList();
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
