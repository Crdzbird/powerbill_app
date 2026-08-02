import 'package:flutter/material.dart';
import 'package:local_theme/local_theme.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

extension ThemeEnumExtension on ThemeEnum {
  String toIntl(BuildContext context) => switch (this) {
    ThemeEnum.light => context.l10n.light,
    ThemeEnum.dark => context.l10n.dark,
    ThemeEnum.system => context.l10n.system,
  };
}
