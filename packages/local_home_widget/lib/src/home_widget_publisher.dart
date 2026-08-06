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
/// `MemoryWidgetPublisher`, which lives beside this one.
abstract interface class WidgetPublisher {
  /// Stores [payload] and asks both platforms to redraw.
  Future<void> publish(WidgetPayload payload);

  /// Tells the widget whether the user asked for the glass material.
  ///
  /// Its own key rather than a field on the payload: a payload written by an
  /// older build has no such field, so folding it in would make every cached
  /// day fail to decode. The two also change at different times.
  Future<void> publishGlass({required bool enabled});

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

  /// Must match the widget extension's `glassKey`.
  static const String glassKey = 'powerbill_glass';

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
  Future<void> publishGlass({required bool enabled}) async {
    await HomeWidget.setAppGroupId(iOSAppGroupId);
    await HomeWidget.saveWidgetData<bool>(glassKey, enabled);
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
