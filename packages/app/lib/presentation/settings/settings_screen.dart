import 'package:app/presentation/settings/widgets/settings_body.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Settings, grouped by what each thing is for.
///
/// Everything used to sit in one flat list: labelled chips, switches with
/// paragraphs under them and bare text, with nothing marking where one concern
/// ended and the next began, and the notification error floating above the
/// switches it was about. Sections are what make a screen like this scannable,
/// because you look for the heading rather than reading every row.
///
/// The sections themselves live in [SettingsBody]. The bar stays here and
/// stays uncapped, because a navigation bar belongs to the window rather than
/// to the column of content under it.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            PlatformSliverAppbar(
              title: Text(
                context.l10n.settings,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              centerTitle: true,
              stretch: true,
            ),
            const SliverToBoxAdapter(child: SettingsBody()),
            const SliverToBoxAdapter(
              child: SizedBox(height: PowerbillSpacing.space8),
            ),
          ],
        ),
      ),
    );
  }
}
