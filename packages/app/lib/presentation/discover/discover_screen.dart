import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/discover/model/discover_entry.dart';
import 'package:app/presentation/discover/widgets/discover_row.dart';
import 'package:app/presentation/widgets/adaptive_scroll_view.dart';
import 'package:app/presentation/widgets/platform_sliver_appbar.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Everything the app can do, on one screen.
///
/// Most of this was already discoverable in the sense that you would find it
/// by tapping everything — the forecast is behind a lightbulb, the band cue is
/// behind a long press, and colour-vision correction is a settings row nobody
/// opens unless they already suspect it exists. That is not discovery, it is
/// luck, and a feature nobody finds may as well not have shipped.
///
/// A flat list rather than a carousel of onboarding cards: this is reference
/// material, reached from Settings whenever someone wonders what else is here,
/// not a wall to get past on first launch. The app already asks for one thing
/// on first run and a second interruption would be one too many.
class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AdaptiveScrollView(
          slivers: [
            PlatformSliverAppbar(
              title: Text(
                context.l10n.discoverTitle,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              centerTitle: true,
              stretch: true,
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  PowerbillSpacing.space6,
                  PowerbillSpacing.space2,
                  PowerbillSpacing.space6,
                  PowerbillSpacing.space4,
                ),
                child: Text(
                  context.l10n.discoverSubtitle,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            SliverList.builder(
              itemCount: DiscoverEntry.values.length,
              itemBuilder: (listContext, index) =>
                  DiscoverRow(entry: DiscoverEntry.values[index]),
            ),
          ],
        ),
      ),
    );
  }
}
