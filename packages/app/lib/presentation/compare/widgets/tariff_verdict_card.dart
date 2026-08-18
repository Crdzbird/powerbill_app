import 'dart:async';

import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/sheet_extension.dart';
import 'package:app/presentation/compare/cubit/verdict/tariff_verdict_cubit.dart';
import 'package:app/presentation/compare/widgets/contract_sheet.dart';
import 'package:app/presentation/compare/widgets/tariff_verdict_answer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// How somebody's own contract did against the market.
///
/// The one thing on this screen that is about them rather than about Spain.
/// Everything else here is the same two numbers for everybody in the country.
class TariffVerdictCard extends StatelessWidget {
  const TariffVerdictCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TariffVerdictCubit, TariffVerdictState>(
      builder: (bContext, state) => PlatformCard(
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Text(
                bContext.l10n.yourTariffTitle,
                style: bContext.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (state.verdict case final verdict?)
                TariffVerdictAnswer(verdict: verdict)
              else
                Text(
                  state.contract == null
                      ? bContext.l10n.yourTariffInvite
                      : bContext.l10n.yourTariffNotEnough,
                  style: bContext.textTheme.bodyMedium,
                ),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: PlatformTextButton(
                  onPressed: () => _edit(bContext),
                  child: Text(
                    state.contract == null
                        ? bContext.l10n.yourTariffAdd
                        : bContext.l10n.yourTariffEdit,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The sheet is built in the root overlay, above this screen's providers,
  /// so the cubit travels with it.
  void _edit(BuildContext context) {
    unawaited(
      context.showSheet(
        KeyEnum.contractKey.key,
        child: BlocProvider.value(
          value: context.read<TariffVerdictCubit>(),
          child: const ContractSheet(),
        ),
      ),
    );
  }
}
