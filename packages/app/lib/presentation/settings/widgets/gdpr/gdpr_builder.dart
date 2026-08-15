import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:app/presentation/settings/widgets/gdpr/gdpr_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_gdpr/local_gdpr.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';

class GdprBuilder extends StatelessWidget {
  const GdprBuilder({super.key, this._gdprCubit}) : super();

  final GdprCubit? _gdprCubit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value:
          _gdprCubit ??
          GdprCubit(
            context.read<GdprLocalDatasource>(),
            context.read<PreferencesDataSource>(),
          ),
      child: const GdprTile(),
    );
  }
}
