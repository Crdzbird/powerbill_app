import 'dart:async';

import 'package:app/models/price_series.dart';
import 'package:app/presentation/settings/cubit/series/price_series_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Choosing which regulated series to read.
///
/// Two options, and only two, because the publisher splits Spain two ways.
/// Offering Canarias or Baleares separately would be offering a choice that
/// returns the same numbers.
class PriceSeriesSheet extends StatelessWidget {
  const PriceSeriesSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PriceSeriesCubit, PriceSeriesState>(
      builder: (bContext, state) => RadioGroup<PriceSeries>(
        groupValue: state.selected,
        onChanged: (value) => _pick(bContext, value),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Only what the server publishes. `ree_pvpc_cym` answers 500 until
            // the backend that seeds it ships, and a choice that blanks the
            // app is worse than no choice.
            for (final series in PriceSeries.values)
              if (state.offers(series))
                RadioListTile<PriceSeries>.adaptive(
                  value: series,
                  title: Text(series.title(bContext)),
                  subtitle: Text(series.subtitle(bContext)),
                ),
            const SizedBox(height: PowerbillSpacing.space4),
          ],
        ),
      ),
    );
  }

  void _pick(BuildContext context, PriceSeries? series) {
    if (series == null) return;
    unawaited(context.read<PriceSeriesCubit>().change(series));
    Navigator.of(context).pop();
  }
}

/// What each series is called, in the reader's language.
extension PriceSeriesLabels on PriceSeries {
  /// The name. Place names are not translated; the words around them are.
  String title(BuildContext context) => switch (this) {
    PriceSeries.mainland => context.l10n.seriesMainland,
    PriceSeries.ceutaMelilla => 'Ceuta y Melilla',
  };

  /// What choosing it means.
  String subtitle(BuildContext context) => switch (this) {
    PriceSeries.mainland => context.l10n.seriesMainlandHint,
    PriceSeries.ceutaMelilla => context.l10n.seriesCeutaHint,
  };
}
