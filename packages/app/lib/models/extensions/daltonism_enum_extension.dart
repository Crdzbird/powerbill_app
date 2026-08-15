import 'package:daltonism/daltonism.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

extension DaltonismEnumExtension on DaltonismEnum {
  String toIntl(BuildContext context) => switch (this) {
    DaltonismEnum.none => context.l10n.none,
    DaltonismEnum.protanomaly => context.l10n.protanomaly,
    DaltonismEnum.deuteranomaly => context.l10n.deuteranomaly,
    DaltonismEnum.tritanomaly => context.l10n.tritanomaly,
    DaltonismEnum.protanopia => context.l10n.protanopia,
    DaltonismEnum.deuteranopia => context.l10n.deuteranopia,
    DaltonismEnum.tritanopia => context.l10n.tritanopia,
    DaltonismEnum.achromatopsia => context.l10n.achromatopsia,
    DaltonismEnum.achromatomaly => context.l10n.achromatomaly,
  };
}
