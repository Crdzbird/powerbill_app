import 'package:material_ui/material_ui.dart';

class PlatformDraggableSheet extends StatefulWidget {
  const PlatformDraggableSheet({
    required this._builder,
    this._initialChildSize = 0.5,
    this._maxChildSize = 1.0,
    this._minChildSize = 0.25,
    this._snap = false,
    super.key,
  });

  /// The builder for the content of the sheet.
  final ScrollableWidgetBuilder _builder;
  final double _initialChildSize;
  final double _maxChildSize;
  final double _minChildSize;
  final bool _snap;

  @override
  State<PlatformDraggableSheet> createState() => _PlatformDraggableSheetState();
}

class _PlatformDraggableSheetState extends State<PlatformDraggableSheet> {
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      builder: widget._builder,
      initialChildSize: widget._initialChildSize,
      maxChildSize: widget._maxChildSize,
      minChildSize: widget._minChildSize,
      snap: widget._snap,
    );
  }
}
