import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// One addressable screen, declared with its place in the hierarchy.
///
/// ## Why this is not a flat list of paths
///
/// go_router joins a nested route's `path` onto its parent's. Declaring a
/// child with an absolute path therefore does not put it at that location —
/// it puts it at `parent + path`, and the location you wrote matches nothing.
/// That is exactly how `/settings` ended up unreachable
/// (`GoException: no routes for location: /settings`), and the previous fix
/// for the general case was a `getSegments(1)` call at every child
/// declaration, which is a rule you have to remember rather than one the
/// compiler keeps.
///
/// Here the hierarchy is declared once, in [child], and everything else is
/// derived: [path] is the full deep-linkable location for navigating, and
/// [segment] is what go_router itself is given — absolute at the top level,
/// relative underneath. Neither is ever hand-written.
@immutable
final class PowerbillRoute {
  const PowerbillRoute._({
    required this.name,
    required this.segment,
    required this.parent,
  });

  /// A route that sits at the top of the tree, or at the root of a shell
  /// branch. [segment] is the whole location and must be absolute.
  factory PowerbillRoute.root({
    required String name,
    required String segment,
  }) {
    assert(
      segment.startsWith('/'),
      'A top-level route is addressed by its full location, so "$segment" '
      'must start with a slash.',
    );
    return PowerbillRoute._(name: name, segment: segment, parent: null);
  }

  /// A route nested under this one. [segment] is a single path segment and
  /// must be relative — see the class doc for what an absolute one does.
  PowerbillRoute child({required String name, required String segment}) {
    assert(
      segment.isNotEmpty && !segment.startsWith('/'),
      'A nested route\'s path is joined onto its parent, so "$segment" must '
      'be relative. Writing it absolute puts the screen at '
      '"${path == '/' ? '' : path}$segment" and leaves "$segment" matching '
      'nothing.',
    );
    return PowerbillRoute._(name: name, segment: segment, parent: this);
  }

  /// Unique name, for `goNamed`-style navigation.
  final String name;

  /// This route's own contribution to the location, which is also exactly
  /// what go_router must be declared with: absolute at the top level,
  /// relative underneath, because go_router prepends the parent itself.
  final String segment;

  /// The route this one is nested under, or null at the top level.
  final PowerbillRoute? parent;

  /// The full location to navigate to. This is what call sites want.
  String get path {
    final parent = this.parent;
    if (parent == null) return segment;
    final prefix = parent.path;
    return prefix.endsWith('/') ? '$prefix$segment' : '$prefix/$segment';
  }

  /// Builds the [GoRoute] for this screen, taking the path from the
  /// declaration above so a declaration site cannot pick the wrong one.
  GoRoute go({
    required Widget Function(BuildContext context, GoRouterState state) builder,
    GlobalKey<NavigatorState>? parentNavigatorKey,
    List<GoRoute> routes = const [],
  }) => GoRoute(
    path: segment,
    name: name,
    parentNavigatorKey: parentNavigatorKey,
    builder: builder,
    routes: routes,
  );

  @override
  String toString() => 'PowerbillRoute($name -> $path)';
}
