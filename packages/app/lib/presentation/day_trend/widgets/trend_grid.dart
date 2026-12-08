import 'package:app/models/day_shape.dart';
import 'package:app/presentation/day_trend/widgets/trend_header.dart';
import 'package:app/presentation/day_trend/widgets/trend_row.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The day's intervals, one row each.
///
/// Content rather than chrome, so it asks for the glass material explicitly
/// instead of inheriting it; see `GlassScope.resolve`. Off, it is the same
/// rounded `surfaceContainer` box it has always been.
///
/// No separators between rows: every row carries a bar, and a bar every few
/// pixels already gives the list its rhythm, so a rule between each pair on
/// top of that was one line too many.
final class TrendGrid extends StatelessWidget {
  const TrendGrid({
    super.key,
    this._powerbills = const [],
    this._scrollController,
    this._shimmer = false,
    this._glass = true,
  });

  factory TrendGrid.shimmer({
    ScrollController? scrollController,
    bool glass = true,
  }) => TrendGrid(
    shimmer: true,
    scrollController: scrollController,
    glass: glass,
  );

  final List<PowerbillEntity> _powerbills;
  final ScrollController? _scrollController;
  final bool _shimmer;

  /// False on a modal sheet, where nothing passes behind the list and the
  /// backdrop it refracts is a stale frame of the sheet sliding up.
  final bool _glass;

  /// Clears the frosted bar the sheet runs beneath, which would otherwise
  /// leave the day's last hour out of reach. Zero when nothing overlaps.
  Widget _bottomInset(BuildContext context) => SliverToBoxAdapter(
    child: SizedBox(height: MediaQuery.paddingOf(context).bottom),
  );

  /// The list's title and the unit its two columns are in; the shimmer was
  /// all the two sliver lists disagreed on.
  Widget get _header =>
      SliverToBoxAdapter(child: TrendHeader(shimmer: _shimmer));

  @override
  Widget build(BuildContext context) {
    final shape = dayShapeOf(_powerbills);
    return Glass(
      glass: _glass,
      glassByDefault: false,
      child: CustomScrollView(
        controller: _scrollController,
        semanticChildCount: _shimmer ? 5 : _powerbills.length,
        slivers: _shimmer
            ? [
                _header,
                SliverList.separated(
                  itemCount: 5,
                  separatorBuilder: (_, _) =>
                      PlatformDivider(indent: context.width * .05),
                  itemBuilder: (_, _) => const TrendRow.shimmer(),
                ),
                _bottomInset(context),
              ]
            : [
                _header,
                SliverList.builder(
                  itemCount: _powerbills.length,
                  itemBuilder: (sContext, index) {
                    final powerbill = _powerbills[index];
                    final value = powerbill.value.toDouble();
                    return TrendRow(
                      powerbill: powerbill,
                      band: shape == null
                          ? PriceBand.average
                          : PriceBand.of(
                              value,
                              min: shape.min,
                              max: shape.max,
                              average: shape.average,
                            ),
                      fraction: shape == null ? 0.5 : positionIn(shape, value),
                    );
                  },
                ),
                _bottomInset(context),
              ],
      ),
    );
  }
}
