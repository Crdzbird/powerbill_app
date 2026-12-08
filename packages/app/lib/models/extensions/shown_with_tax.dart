import 'package:app/models/extensions/price_extension.dart';
import 'package:local_powerbill/local_powerbill.dart';

/// The price the widgets, the watch and Siri show for one interval.
///
/// With tax, server figure first, at the three decimals the dashboard's
/// headline uses, so a glance away from the app reads the same number as the
/// app. Banding still works from the pre-tax value, as it does in the app.
extension ShownWithTax on PowerbillEntity {
  /// This interval's price with tax, written to three decimals.
  String get shownWithTax => (valueWithTax ?? value.withIva).toStringAsFixed(3);
}
