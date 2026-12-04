import 'dart:async';

import 'package:app/models/extensions/clock_label.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/extensions/taxed_window.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_labels.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';
import 'package:share_plus/share_plus.dart';

/// Sends the plan to whoever is actually going to press the button.
///
/// A household is not one person. The one who checks the price is rarely the
/// one standing next to the washing machine, and "put it on at two" is the
/// whole answer, so it should be one tap to send rather than something to
/// read out.
class SharePlanButton extends StatelessWidget {
  const SharePlanButton({
    required this.window,
    required this.appliance,
    required this.saving,
    super.key,
  });

  final PriceWindow window;
  final Appliance appliance;

  /// What the day's worst slot would have added, as the card worked it out.
  final Decimal? saving;

  @override
  Widget build(BuildContext context) {
    return PlatformIconButton(
      tooltip: context.l10n.sharePlan,
      onPressed: () => unawaited(_share(context)),
      child: Icon(Icons.ios_share, semanticLabel: context.l10n.sharePlan),
    );
  }

  Future<void> _share(BuildContext context) async {
    final l10n = context.l10n;
    final text = _message(context, l10n);
    try {
      await SharePlus.instance.share(ShareParams(text: text));
    } on Object {
      // Nothing here is worth a screen. A share sheet that will not open is
      // between the platform and the person; the plan is still on the card
      // they are looking at.
      return;
    }
  }

  /// The sentence that gets sent.
  ///
  /// Plain text, no link and no image. It has to be readable in whatever a
  /// household actually uses, which is a message app, and it has to say the
  /// hours in the publisher's own wall clock rather than the sender's.
  String _message(BuildContext context, AppLocalizations l10n) {
    final cost = window.costWithTaxFor(appliance.watts).preciseIn(context);
    final line = l10n.sharePlanBody(
      appliance.label(context),
      window.startLabel.clockIn(context),
      window.endLabel.clockIn(context),
      cost,
    );
    final saved = saving;
    if (saved == null || saved <= Decimal.zero) return line;
    return '$line\n${l10n.savingVersusWorst(saved.preciseIn(context))}';
  }
}
