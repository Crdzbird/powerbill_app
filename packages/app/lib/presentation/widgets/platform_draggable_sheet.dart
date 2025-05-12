import 'package:flutter/material.dart';

class PlatformDraggableSheet extends StatefulWidget {
  const PlatformDraggableSheet({
    required ScrollableWidgetBuilder builder,
    double initialChildSize = 0.5,
    double maxChildSize = 1.0,
    double minChildSize = 0.25,
    bool snap = false,
    super.key,
  }) : _builder = builder,
       _initialChildSize = initialChildSize,
       _maxChildSize = maxChildSize,
       _minChildSize = minChildSize,
       _snap = snap;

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
