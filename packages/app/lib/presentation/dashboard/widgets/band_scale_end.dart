import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:material_ui/material_ui.dart';

/// One end of the scale, shrunk to whatever room is left rather than pushing
/// the bar out of the row.
final class BandScaleEnd extends StatelessWidget {
  const BandScaleEnd({required this.label, required this.style, super.key});

  /// The price at this end, already formatted.
  final String label;

  /// How to set it, decided once by the scale.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Flexible(
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(label.ltrIsolated, maxLines: 1, style: style),
    ),
  );
}
