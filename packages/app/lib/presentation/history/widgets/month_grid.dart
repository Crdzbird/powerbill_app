import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/presentation/history/cubit/history_cubit.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// A month of tariff days, tinted by how the day's average compares to the
/// rest of the month.
///
/// This **is a sliver** — place it directly in a `CustomScrollView.slivers`,
/// not inside a box widget.
///
/// ## Colour is never the only signal
///
/// Every cell also carries its day number and its price in text, and the
/// cheapest and dearest days are named explicitly above the grid. The tint is
/// a single-hue ramp rather than a red-to-green scale, which is the one thing
/// a red-green colour blind user cannot read — and this app ships a whole
/// colour-blindness package, so undoing that here would be perverse.
class MonthGrid extends StatelessWidget {
  const MonthGrid({
    required HistoryLoaded state,
    required ValueChanged<String> onDaySelected,
    super.key,
  }) : _state = state,
       _onDaySelected = onDaySelected;

  final HistoryLoaded _state;
  final ValueChanged<String> _onDaySelected;

  @override
  Widget build(BuildContext context) {
    // Day 0 of the next month is the last of this one — no month-length
    // table, and February sorts itself out.
    final daysInMonth = DateTime.utc(_state.year, _state.month + 1, 0).day;
    final firstWeekday = DateTime.utc(_state.year, _state.month).weekday;
    final firstDayOfWeek = MaterialLocalizations.of(
      context,
    ).firstDayOfWeekIndex;

    // DateTime.weekday is 1..7 Monday-first; firstDayOfWeekIndex is 0..6
    // Sunday-first. Normalise both to "columns to skip".
    final leading = (firstWeekday - firstDayOfWeek) % 7;
    final byDate = _state.byDate;

    // A real SliverGrid rather than a shrink-wrapped GridView inside a list:
    // shrink-wrapping forces a full layout pass over every cell on each frame,
    // and disables the viewport's own scrolling in favour of the parent's.
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: _WeekdayHeader(firstDayOfWeek: firstDayOfWeek),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          sliver: SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              childAspectRatio: 0.85,
            ),
            itemCount: leading + daysInMonth,
            itemBuilder: (cellContext, index) {
              if (index < leading) return const SizedBox.shrink();
              final day = index - leading + 1;
              final date = DateTime.utc(
                _state.year,
                _state.month,
                day,
              ).asLocalDate;
              return _DayCell(
                day: day,
                summary: byDate[date],
                intensity: byDate[date] == null
                    ? 0
                    : _state.intensityFor(byDate[date]!),
                isToday: date == _state.today,
                onTap: byDate[date]?.hasData ?? false
                    ? () => _onDaySelected(date)
                    : null,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _WeekdayHeader extends StatelessWidget {
  const _WeekdayHeader({required this.firstDayOfWeek});

  final int firstDayOfWeek;

  @override
  Widget build(BuildContext context) {
    // Narrow weekday names in the active locale. Formatting a weekday needs
    // no timezone — any week works as a source of the seven names.
    final format = DateFormat.E(context.locale.toLanguageTag());
    final reference = DateTime.utc(2026, 8, 2); // A Sunday.

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: Row(
        children: [
          for (var i = 0; i < 7; i++)
            Expanded(
              child: Text(
                format.format(
                  reference.add(Duration(days: firstDayOfWeek + i)),
                ),
                textAlign: TextAlign.center,
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.summary,
    required this.intensity,
    required this.isToday,
    this.onTap,
  });

  final int day;
  final DailySummary? summary;

  /// 0 for the month's cheapest day, 1 for its dearest.
  final double intensity;
  final bool isToday;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final data = summary;
    final hasData = data?.hasData ?? false;

    // A single-hue alpha ramp: readable for every kind of colour vision, and
    // it keeps working under the app's colour-blindness themes.
    final tint = hasData
        ? context.colorScheme.primary.withValues(
            alpha: 0.12 + intensity * 0.55,
          )
        : context.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4);

    return Semantics(
      button: hasData,
      label: hasData
          ? '$day, ${data!.average.asPriceOr('')}'
          : '$day, ${context.l10n.noDataPublished}',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          decoration: BoxDecoration(
            color: tint,
            borderRadius: BorderRadius.circular(10),
            border: isToday
                ? Border.all(color: context.colorScheme.primary, width: 2)
                : null,
          ),
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$day',
                style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: isToday ? FontWeight.w800 : FontWeight.w600,
                  color: hasData
                      ? context.colorScheme.onSurface
                      : context.colorScheme.onSurfaceVariant,
                ),
              ),
              if (hasData)
                FittedBox(
                  child: Text(
                    // Three decimals: the cell is small, and the full
                    // five-decimal value is on the day screen behind the tap.
                    data!.average!.toStringAsFixed(3),
                    style: context.textTheme.labelSmall?.copyWith(
                      color: data.hasNegativePrice
                          ? context.colorScheme.tertiary
                          : context.colorScheme.onSurfaceVariant,
                      fontWeight: data.hasNegativePrice
                          ? FontWeight.w700
                          : null,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
