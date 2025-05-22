import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/widgets/current_time.dart';
import 'package:app/presentation/router/powerbill_screen_enum.dart';
import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DateBuilder extends StatelessWidget {
  const DateBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        return switch (state) {
          PowerbillLoading() || PowerbillError() => CurrentTime.shimmer(),
          PowerbillLoaded() => CurrentTime.time(
            time: state.currentPowerbill.date,
            onTextTap: () async {
              final result =
                  await bContext.read<PowerbillCubit>().availableDays();
              if (bContext.mounted) {
                final resultDate = await bContext.showAdaptiveDatePicker(
                  KeyEnum.datePickerKey.key,
                  firstDate: result.first,
                  lastDate: result.last,
                  mode: CupertinoDatePickerMode.date,
                );
                if (resultDate != null && bContext.mounted) {
                  bContext.go(
                    PowerbillScreenEnum.dayTrend.path,
                    extra: {'date': (resultDate as DateTime).toUtcNoTime()},
                  );
                }
              }
            },
          ),
        };
      },
    );
  }
}
