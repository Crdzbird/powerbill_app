import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// What each push topic is called, and what it promises.
///
/// The mapping lives here rather than in the settings widget so the switches
/// can be built by walking [SubscriptionTopic.values]. Adding a topic to the
/// enum then adds a switch, and forgetting to describe it is a compile error
/// rather than a blank row on the settings screen.
extension SubscriptionTopicExtension on SubscriptionTopic {
  /// The switch's label.
  String title(AppLocalizations l10n) => switch (this) {
    SubscriptionTopic.lowestFare => l10n.lowestFareNotification,
    SubscriptionTopic.aboveAvg => l10n.aboveAvgNotification,
    SubscriptionTopic.window => l10n.windowNotification,
    SubscriptionTopic.free => l10n.freeNotification,
    SubscriptionTopic.unusual => l10n.unusualNotification,
    SubscriptionTopic.spike => l10n.spikeNotification,
  };

  /// What the user gets by turning it on, in terms of what they would do
  /// about it rather than what the backend measures.
  String description(AppLocalizations l10n) => switch (this) {
    SubscriptionTopic.lowestFare => l10n.descriptionLowestFareNotification,
    SubscriptionTopic.aboveAvg => l10n.descriptionAboveAvgNotification,
    SubscriptionTopic.window => l10n.descriptionWindowNotification,
    SubscriptionTopic.free => l10n.descriptionFreeNotification,
    SubscriptionTopic.unusual => l10n.descriptionUnusualNotification,
    SubscriptionTopic.spike => l10n.descriptionSpikeNotification,
  };
}
