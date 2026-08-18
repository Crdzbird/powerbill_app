import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/sheet_extension.dart';
import 'package:app/models/price_series.dart';
import 'package:app/presentation/settings/cubit/series/price_series_cubit.dart';
import 'package:app/presentation/settings/widgets/price_series_sheet.dart';
import 'package:app/presentation/settings/widgets/settings_section.dart';
import 'package:app/presentation/settings/widgets/settings_value_row.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Which prices this household is actually shown.
///
/// One row, because there is one thing to decide. PVPC is published as two
/// territorial series and every household is on one of them; being shown the
/// wrong one moves which hour the app calls cheapest.
class PricesSection extends StatelessWidget {
  /// Creates the section.
  const PricesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: context.l10n.sectionPrices,
      children: [
        SettingsValueRow(
          label: context.l10n.seriesLabel,
          value: BlocBuilder<PriceSeriesCubit, PriceSeries>(
            builder: (bContext, series) => Text(
              series.title(bContext),
              style: bContext.textTheme.labelLarge,
            ),
          ),
          onTap: () => context.showSheet(
            isScrollControlled: false,
            KeyEnum.priceSeriesKey.key,
            child: const PriceSeriesSheet(),
          ),
        ),
      ],
    );
  }
}
