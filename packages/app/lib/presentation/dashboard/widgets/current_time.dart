import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/l10n/l10n.dart';
import 'package:flutter/material.dart';

class CurrentTime extends StatelessWidget {
  CurrentTime({
    super.key,
    DateTime? time,
    bool shimmer = false,
    VoidCallback? onTextTap,
  }) : _time = time ?? DateTime.now(),
       _shimmer = shimmer,
       _onTextTap = onTextTap;

  factory CurrentTime.shimmer() => CurrentTime(shimmer: true);
  factory CurrentTime.time({required DateTime time, VoidCallback? onTextTap}) =>
      CurrentTime(time: time, onTextTap: onTextTap);
  final DateTime _time;
  final bool _shimmer;
  final VoidCallback? _onTextTap;

  @override
  Widget build(BuildContext context) {
    if (_shimmer) {
      return Text(
        context.l10n.today(_time),
        style: context.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      );
    }
    return SelectableText(
      context.l10n.today(_time),
      style: context.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      textAlign: TextAlign.center,
      onTap: _onTextTap,
    );
  }
}
