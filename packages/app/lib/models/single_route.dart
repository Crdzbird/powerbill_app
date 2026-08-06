import 'package:flutter/foundation.dart';

/// Keeps one route per key open at a time.
///
/// ## What this replaced
///
/// Both the sheet and the date picker used to guard themselves with a map of
/// `Completer`s that never worked. The map was an expression-bodied getter —
/// `get _keys => <String, Completer<Object?>>{}` — so every access built a new
/// empty one: the `containsKey` check was always false, the write went into a
/// throwaway, and the guard had never once fired. Had the map persisted it
/// would have been worse, because nothing ever completed those completers, so
/// the second caller would have been handed a future that never finished.
///
/// ## Why a future and not a completer
///
/// The thing being guarded already returns exactly the future the second
/// caller wants: `showModalBottomSheet` and friends complete when the route
/// pops, carrying whatever it popped with. Keeping a `Completer` alongside
/// that means owning a second lifetime and remembering to close it by hand
/// from a `PopScope` callback — which is the part that was missing. Holding
/// the route's own future instead means there is nothing to forget.
abstract final class SingleRoute {
  /// Routes currently open, by key.
  ///
  /// Static because the guard has to outlive the widget that opened the route
  /// — the whole point is to answer a second tap that may arrive after the
  /// first caller's element is gone.
  static final Map<String, Future<Object?>> _open = <String, Future<Object?>>{};

  /// Runs [open], unless [id] is already showing.
  ///
  /// A second call while the first route is up returns the first one's future
  /// rather than stacking an identical route on top of it — the double tap on
  /// a settings row that used to open two sheets.
  ///
  /// The entry is removed when the route completes, however it completes, so a
  /// sheet that has been dismissed can be opened again. Registering before
  /// attaching the cleanup matters: a route that somehow finished immediately
  /// would otherwise be cleaned up before it was ever recorded, and its key
  /// would then be stuck open forever.
  static Future<Object?> guard(String id, Future<Object?> Function() open) {
    final showing = _open[id];
    if (showing != null) return showing;

    final route = open();
    _open[id] = route;
    return route.whenComplete(() => _open.remove(id));
  }

  /// Whether [id] is currently showing.
  @visibleForTesting
  static bool isOpen(String id) => _open.containsKey(id);

  /// Forgets every open route.
  ///
  /// The map is static, so without this one test's leftovers become the next
  /// test's mysterious no-op.
  @visibleForTesting
  static void reset() => _open.clear();
}
