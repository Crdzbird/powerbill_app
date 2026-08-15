import 'package:local_font/local_font.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

extension FontsEnumExtension on FontEnum {
  String toIntl(BuildContext context) => switch (this) {
    FontEnum.kansas => context.l10n.kansas,
    FontEnum.polar => context.l10n.polar,
    FontEnum.segoeUI => context.l10n.segoeUI,
    FontEnum.roboto => context.l10n.roboto,
  };
}
