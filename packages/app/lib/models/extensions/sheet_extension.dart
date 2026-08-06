import 'dart:async';

import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Presenting a modal sheet, and deciding what it is made of.
///
/// Split out of `BuildContextExtension` when the glass wiring pushed that file
/// past its size budget. Sheet presentation was the largest thing in it that
/// had nothing to do with the rest, so it is the piece that left.
extension SheetExtension on BuildContext {
  Map<String, Completer<Object?>> get _keys => <String, Completer<Object?>>{};

  Future<Object?> showSheet(
    Key key, {
    required Widget child,
    bool canPop = true,
    bool useNestedNavigation = false,
    bool isScrollControlled = true,
    bool useRootNavigator = true,
    bool showDragHandle = false,
    bool enableDrag = true,
    bool useSafeArea = true,
    double elevation = 0,
    BoxConstraints? constraints,
    bool? glass,
  }) {
    if (_keys.containsKey('${key.hashCode}')) {
      return _keys[key.toStringHashCode]!.future;
    }
    _keys[key.toStringHashCode] = Completer<Object?>();
    return showModalBottomSheet<Object?>(
      context: this,
      useRootNavigator: useRootNavigator,
      isScrollControlled: isScrollControlled,
      isDismissible: canPop,
      elevation: elevation,
      showDragHandle: showDragHandle,
      enableDrag: enableDrag,
      useSafeArea: useSafeArea,
      constraints: constraints,
      barrierLabel: materialLocalizations.modalBarrierDismissLabel,
      backgroundColor: glass == true ? Colors.transparent : null,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      // The sheet is built in the root overlay, above wherever the app
      // installed the scope, so the scope has to travel with it or the Glass
      // below finds nothing and renders solid however the app is configured.
      builder: (_) => GlassOverlay.carry(
        this,
        child: PopScope(
          onPopInvokedWithResult: (didPop, result) =>
              _keys.remove(key.toStringHashCode),
          canPop: canPop,
          child: Glass(
            // Off unless the caller asks. A sheet is a surface you read, and
            // the sheets that carry a list have been tried frosted and
            // reverted: the settings list behind showed through the language
            // list in front and both became hard to read, while tinting hard
            // enough to fix it just made an opaque sheet with extra steps.
            // Those callers still pass nothing and still get a solid sheet.
            // The short prose ones — the consent and cue prompts, which have
            // no list behind them to bleed through — can pass true.
            glass: glass,
            glassByDefault: false,
            radius: 0,
            child: SafeArea(top: false, child: child),
          ),
        ),
      ),
    );
  }
}
