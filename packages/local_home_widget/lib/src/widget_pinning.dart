import 'package:home_widget/home_widget.dart';
import 'package:local_home_widget/src/home_widget_publisher.dart';

/// Adding the home-screen widget, where the platform allows it.
///
/// Android has `AppWidgetManager.requestPinAppWidget`, so one tap can put the
/// widget on the home screen through a system dialog. iOS has no equivalent —
/// the plugin says as much, and its `isRequestPinWidgetSupported` answers
/// false there. Apple gives an app no way to place its own widget, and no URL
/// that opens the gallery either.
///
/// So this reports what is possible rather than pretending both are the same.
/// A caller that gets [canPin] false should explain the manual steps instead of
/// offering a button that does nothing.
abstract final class WidgetPinning {
  /// The provider the pin request refers to. Android matches on the class.
  static const String _androidProvider =
      'ni.devotion.powerbill.PowerbillWidgetProvider';

  /// Whether the platform can put the widget there on request.
  ///
  /// False on iOS always, and on Android launchers that do not support
  /// pinning — some do not, and the manager says which.
  static Future<bool> canPin() async {
    try {
      return await HomeWidget.isRequestPinWidgetSupported() ?? false;
    } on Object {
      // No plugin registered, or a launcher that answers oddly. Either way
      // the honest answer is "cannot", not an error on a settings screen.
      return false;
    }
  }

  /// Asks the launcher to pin the widget.
  ///
  /// The system dialog owns the outcome from here — the user may decline, and
  /// there is no callback saying which they chose. Nothing to report back.
  static Future<void> pin() async {
    await HomeWidget.setAppGroupId(powerbillAppGroupId);
    await HomeWidget.requestPinWidget(
      name: 'PowerbillWidgetProvider',
      qualifiedAndroidName: _androidProvider,
    );
  }
}
