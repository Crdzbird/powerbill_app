import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

extension ThemeModeExtension on ThemeMode {
  String toIntl(BuildContext context) => switch (this) {
    ThemeMode.system => context.l10n.system,
    ThemeMode.light => context.l10n.light,
    ThemeMode.dark => context.l10n.dark,
  };
}
