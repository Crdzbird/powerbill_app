import 'dart:async';

import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Fetches the day again when the language on screen changes.
///
/// The server writes the hour ranges in the language it is asked for, and a
/// cached row keeps the language it was fetched in. Without this, switching
/// language showed the publisher's own label until the next pull to refresh.
///
/// Reacts to the locale itself rather than to the language setting, because
/// the request has to leave after `ApiLanguageSync` has pointed the client at
/// the new language, and that happens in the same rebuild, higher up.
class LanguageRefetch extends StatefulWidget {
  const LanguageRefetch({required this.child, super.key});

  final Widget child;

  @override
  State<LanguageRefetch> createState() => _LanguageRefetchState();
}

class _LanguageRefetchState extends State<LanguageRefetch> {
  String? _language;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final language = localeTagOf(context);
    final previous = _language;
    _language = language;
    if (previous == null || previous == language) return;
    unawaited(context.read<PowerbillCubit>().relocalize(context.l10n));
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
