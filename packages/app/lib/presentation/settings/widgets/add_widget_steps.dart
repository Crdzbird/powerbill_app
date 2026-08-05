import 'package:app/models/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// How to add the widget by hand, for the platform that offers no other way.
class AddWidgetSteps extends StatelessWidget {
  /// Creates the sheet body.
  const AddWidgetSteps({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        PowerbillSpacing.space6,
        PowerbillSpacing.space5,
        PowerbillSpacing.space6,
        PowerbillSpacing.space6,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.addWidget,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: PowerbillSpacing.space4),
          Text(
            context.l10n.addWidgetIosSteps,
            style: context.textTheme.bodyMedium,
          ),
          const SizedBox(height: PowerbillSpacing.space5),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.l10n.gotIt),
            ),
          ),
        ],
      ),
    );
  }
}
