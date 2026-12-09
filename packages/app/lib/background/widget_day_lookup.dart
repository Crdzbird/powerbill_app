import 'package:app/models/extensions/powerbill_cache_extension.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// The tariff day covering [now] and its rows, for the widget to publish.
///
/// Read from the database first. A stored day that already covers [now] is
/// handed back as it is, with no request: the app or the evening prefetch
/// usually banked it hours earlier, and a background wake-up that goes to
/// the network anyway spends radio time on rows it already has. The network
/// is asked only when nothing stored covers [now]. Null when neither has a
/// day that does.
Future<(String, List<PowerbillEntity>)?> widgetDayAt(
  PowerbillRepository repository, {
  required DateTime now,
}) async {
  final day = await repository.currentTariffDay(now: now);
  final cached = await repository.getPowerbillByDate(day);
  if (cached.coversMoment(now)) return (day, cached);

  final (error, fetched) = await repository.fetchByDate(day);
  if (error != null) return null;
  final stored = fetched ?? await repository.getPowerbillByDate(day);
  if (!stored.coversMoment(now)) return null;
  return (day, stored);
}
