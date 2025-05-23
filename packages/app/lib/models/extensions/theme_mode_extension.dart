import 'package:app/presentation/l10n/l10n.dart';
import 'package:flutter/material.dart';

extension ThemeModeExtension on ThemeMode {
  String toIntl(BuildContext context) => switch (this) {
    ThemeMode.system => context.l10n.system,
    ThemeMode.light => context.l10n.light,
    ThemeMode.dark => context.l10n.dark,
  };
}
