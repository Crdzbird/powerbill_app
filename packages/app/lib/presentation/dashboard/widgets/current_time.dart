import 'package:app/models/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// The tariff day.
///
/// Takes the API's `local_date` string (`"2026-08-02"`) rather than an
/// instant. It is localised for display — formatting a *calendar date* per
/// locale is fine, since only the year/month/day fields are read and no
/// timezone is ever consulted. See `LocalDateString.asCalendarDate`.
class CurrentTime extends StatelessWidget {
  const CurrentTime({
    super.key,
    String localDate = '',
    bool shimmer = false,
    VoidCallback? onTextTap,
  }) : _localDate = localDate,
       _shimmer = shimmer,
       _onTextTap = onTextTap;

  factory CurrentTime.shimmer() => const CurrentTime(shimmer: true);

  factory CurrentTime.time({
    required String localDate,
    VoidCallback? onTextTap,
  }) => CurrentTime(localDate: localDate, onTextTap: onTextTap);

  final String _localDate;
  final bool _shimmer;
  final VoidCallback? _onTextTap;

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );
    final date = _localDate.asCalendarDate;
    // No date yet (loading, or nothing ingested). Show a placeholder rather
    // than today's date, which would claim data the app does not have.
    final label = date == null ? '--/--/----' : context.l10n.today(date);

    if (_shimmer) return Text(label, style: style);

    return SelectableText(
      label,
      style: style,
      textAlign: TextAlign.center,
      onTap: _onTextTap,
    );
  }
}
