import 'package:local_home_widget/src/home_widget_publisher.dart';
import 'package:local_home_widget/src/widget_payload.dart';

/// A publisher that keeps the payload in memory, for tests and previews.
final class MemoryWidgetPublisher implements WidgetPublisher {
  /// Every payload published, in order, so a test can assert that the widget
  /// was refreshed once rather than on every rebuild.
  final List<WidgetPayload> writes = [];

  @override
  Future<void> publish(WidgetPayload payload) async => writes.add(payload);

  @override
  Future<WidgetPayload?> published() async =>
      writes.isEmpty ? null : writes.last;
}
