import 'package:home_widget/home_widget.dart';
import 'package:local_home_widget/src/widget_payload.dart';
import 'package:local_home_widget/src/widget_payload_codec.dart';

/// The App Group the app and the iOS widget extension share.
///
/// Declared once here because four places must agree on it: this file,
/// `Runner.entitlements`, `PowerbillWidget.entitlements`, and the App Group
/// registered in the developer portal. A mismatch is silent — the extension
/// reads its own empty container and the widget renders blank.
const String powerbillAppGroupId = 'group.ni.devotion.powerbill';

/// Writes the tariff day where the home-screen widgets can read it.
///
/// The seam is here rather than a direct `HomeWidget` call at the call site
/// so the repository can be tested without a platform channel — see
/// [MemoryWidgetPublisher].
abstract interface class WidgetPublisher {
  /// Stores [payload] and asks both platforms to redraw.
  Future<void> publish(WidgetPayload payload);

  /// What was last published, or null if nothing was.
  Future<WidgetPayload?> published();
}

/// The production publisher, over the platform's shared storage.
final class HomeWidgetPublisher implements WidgetPublisher {
  /// Creates the publisher.
  const HomeWidgetPublisher({
    required this.iOSAppGroupId,
    this.androidProvider = defaultAndroidProvider,
    this.iOSWidgetName = defaultIOSWidgetName,
  });

  /// The key the payload is stored under. Both platforms read this name.
  static const String payloadKey = 'powerbill_tariff_day';

  /// The Android receiver, fully qualified because the widget lives in the
  /// app's own package rather than the plugin's.
  static const String defaultAndroidProvider =
      'ni.devotion.powerbill.PowerbillWidgetProvider';

  /// The WidgetKit kind, which must match the Swift side exactly.
  static const String defaultIOSWidgetName = 'PowerbillWidget';

  /// The App Group both the app and the iOS extension are members of.
  ///
  /// Without it the extension reads its own empty container and the widget
  /// stays blank with no error anywhere — so it is required rather than
  /// defaulted.
  final String iOSAppGroupId;

  /// The Android provider to poke after writing.
  final String androidProvider;

  /// The iOS widget kind to reload after writing.
  final String iOSWidgetName;

  @override
  Future<void> publish(WidgetPayload payload) async {
    await HomeWidget.setAppGroupId(iOSAppGroupId);
    await HomeWidget.saveWidgetData<String>(payloadKey, payload.encode());
    await HomeWidget.updateWidget(
      qualifiedAndroidName: androidProvider,
      iOSName: iOSWidgetName,
    );
  }

  @override
  Future<WidgetPayload?> published() async {
    await HomeWidget.setAppGroupId(iOSAppGroupId);
    return parseWidgetPayload(
      await HomeWidget.getWidgetData<String>(payloadKey),
    );
  }
}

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
