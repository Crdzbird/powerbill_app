import 'package:app/models/single_route.dart';
import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Presenting a modal sheet.
///
/// A sheet is always solid. Premium glass refracts a capture of what is
/// behind it, and from a modal route that capture comes back empty, so a
/// frosted sheet drew its text straight over the page underneath it.
///
/// Split out of `BuildContextExtension` when the glass wiring pushed that file
/// past its size budget. Sheet presentation was the largest thing in it that
/// had nothing to do with the rest, so it is the piece that left.
extension SheetExtension on BuildContext {
  /// Shows [child] on a modal sheet, at most one per [key] at a time.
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
  }) {
    return SingleRoute.guard(
      key.toStringHashCode,
      () => showModalBottomSheet<Object?>(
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
        clipBehavior: Clip.antiAliasWithSaveLayer,
        // The sheet is built in the root overlay, above wherever the app
        // installed the scope, so the scope has to travel with it or the Glass
        // below finds nothing and renders solid however the app is configured.
        builder: (_) => GlassOverlay.carry(
          this,
          // No pop callback any more: the guard now releases the key when the
          // route's own future completes, which happens however the sheet goes
          // away rather than only on the paths that remembered to say so.
          child: PopScope(
            canPop: canPop,
            child: Glass(
              glass: false,
              radius: 0,
              child: SafeArea(top: false, child: child),
            ),
          ),
        ),
      ),
    );
  }
}
