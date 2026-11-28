@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// A size budget for source files, enforced as a ratchet.
///
/// A flat "no file over 100 lines" rule would fail on 55 files the day it
/// landed, which makes it noise rather than a check. Instead every file that
/// is already over budget is recorded below at its current size, and the rule
/// is that it may only ever get smaller:
///
///   * a file not in the list must stay within the budget;
///   * a file already in the list must not grow past its recorded size;
///   * a file in the list that is now within budget must be removed from
///     it, so the list only ever shrinks.
///
/// The list is the backlog. Shortening it is the point; adding to it is not.
///
/// Four entries once went **up** for `/api/subscriptions/topics`: the
/// declaration, the implementation, the repository interface and its usecase,
/// one endpoint threaded through the four layers it had to cross. All four
/// have come back down, because the endpoint is gone. The switches it fed are
/// worked out on the device now, and a catalogue of push topics that nothing
/// reads is not something to keep paying four files to carry.
///
/// `powerbill_repository.dart` went up by one, for a `part` line. A new file
/// in a part-based library cannot be added without it, and the alternative was
/// putting the caching rule inside the 245-line file it exists to keep out of.
///
/// One endpoint went up five files, which is the shape this repository has
/// been through before: `/api/generation` needed a declaration, an
/// implementation, a repository method, its usecase and a card's place in a
/// view. It buys the one thing in the app that is not about money, and the
/// backend had to build it first.
///
/// `app_screen.dart` went up two more when the series cubit started asking
/// the server which series exist. It is the composition root and that is a
/// constructor argument and a `..load()`, but it is what stops the picker
/// offering a source the backend has not shipped, which blanks the app.
///
/// The read side of the cache went up too, and for one reason: a source filter.
/// Three DAO queries had to gain the `sourceCode` every other query already
/// took, and the usecase had to pass it on every read and fetch. Without it a
/// household that switched series would get both of them back from the cache
/// for the same day, which is 48 rows where the screen expects 24.
///
/// The three entrypoints went up by two each, and `app_screen.dart` by four,
/// when PVPC stopped being one price. Each entrypoint hands the repository the
/// series this household is on, and the composition root gained the cubit that
/// changes it. Both are lists of wiring, and the alternative was threading a
/// source parameter through nine screens that have no opinion about it.
///
/// `powerbill.dart` went up by fifteen when the API started sending the taxed
/// price. A wire model's shape is dictated by the wire, and two new fields
/// cost six places each: the constructor, `fromMap`, the field, `copyWith`,
/// `toJson` and `props`. The alternative was leaving the client multiplying by
/// a hard-coded 1.21 and being wrong on the day Spanish VAT moves.
///
/// `app_screen.dart` went up by two for the same reason: it is a composition
/// root of twenty fields and twenty-one providers, and it gained one more when
/// the haptic cue got a cubit. Two more when the price alerts stopped reading
/// the dashboard's cubit from a route it is not under and took the repository
/// instead. There is nothing in it to shorten that would not make it worse to
/// read.
///
/// The three entrypoints came back under budget and off the list when
/// OneSignal went, taking its cubit's 150 lines with it, and `app_screen.dart`
/// came down by two: the push wiring is one object now, not a datasource and
/// a cubit threaded through separately.
///
/// `worker_isolate_runner.dart` is on the list at the size it landed at. It
/// arrived without an entry and failed this test on master; splitting it is
/// its own change, so it is recorded here to be ratcheted down from.
///
/// `trend_chart.dart` came down from 192 to 125 when the series, the ramp,
/// the now marker and the chrome moved to files of their own, and to 112
/// when its y-range followed them. The entry is
/// tightened to what it measures rather than left where it was, which is the
/// only way the list ratchets rather than drifts.
void main() {
  const maxLines = 100;

  /// Paths are relative to the workspace root.
  const overBudget = <String, int>{
    'packages/app/lib/models/extensions/build_context_extension.dart': 215,
    'packages/app/lib/presentation/app/screen/app_screen.dart': 129,
    'packages/app/lib/presentation/best_hours/view/best_hours_view.dart': 148,
    'packages/app/lib/presentation/compare/cubit/compare_state.dart': 103,
    'packages/app/lib/presentation/compare/view/compare_view.dart': 131,
    'packages/app/lib/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart':
        176,
    'packages/app/lib/presentation/day_trend/widgets/trend_chart.dart': 112,
    'packages/app/lib/presentation/history/cubit/history_state.dart': 115,
    'packages/app/lib/presentation/history/view/history_view.dart': 161,
    'packages/app/lib/presentation/history/widgets/month_grid.dart': 208,
    'packages/app/lib/presentation/widgets/html/generic_webview.dart': 114,
    'packages/daltonism/lib/src/adaptive/adaptive_color_scheme.dart': 124,
    'packages/daltonism/lib/src/color_transform/color_matrix.dart': 131,
    'packages/daltonism/lib/src/color_transform/color_transform.dart': 148,
    'packages/daltonism/lib/src/contrast/wcag_contrast.dart': 129,
    'packages/daltonism/lib/src/detection/color_blindness_test.dart': 292,
    'packages/daltonism/lib/src/enum/daltonism_enum.dart': 241,
    'packages/daltonism/lib/src/export/palette_exporter.dart': 107,
    'packages/daltonism/lib/src/extensions/color_extension.dart': 129,
    'packages/daltonism/lib/src/naming/color_namer.dart': 144,
    'packages/daltonism/lib/src/palette/accessible_palette.dart': 128,
    'packages/daltonism/lib/src/substitution/color_substitution.dart': 155,
    'packages/daltonism/lib/src/utils/color_parsing.dart': 139,
    'packages/daltonism/lib/src/widgets/daltonism_animated_filter.dart': 102,
    'packages/daltonism/lib/src/widgets/daltonism_debug_overlay.dart': 233,
    'packages/extensive_extensions/lib/src/extensions/string_extension.dart':
        117,
    'packages/local_isolate/lib/src/worker_isolate_runner.dart': 197,
    'packages/local_notification/lib/src/local_notification/local_notification.dart':
        142,
    'packages/local_powerbill/lib/src/datasource/powerbill/powerbill_dao.dart':
        353,
    'packages/local_powerbill/lib/src/extension/powerbill_entity_extension.dart':
        102,
    'packages/local_powerbill/lib/src/extension/powerbill_list_entity_extension.dart':
        129,
    'packages/local_powerbill/lib/src/planner/price_window.dart': 164,
    'packages/powerbill_repository/lib/src/powerbill_repository.dart': 125,
    'packages/powerbill_repository/lib/src/powerbill_usecase.dart': 280,
    'packages/powerbill_ui/lib/src/widgets/fading_edge_scrollview.dart': 309,
    'packages/powerbill_ui/lib/src/widgets/marquee_text.dart': 270,
    'packages/powerbill_ui/lib/src/widgets/platform_elevated_button.dart': 287,
    'packages/powerbill_ui/lib/src/widgets/platform_outline_button.dart': 291,
    'packages/powerbill_ui/lib/src/widgets/platform_text_button.dart': 215,
    'packages/powerbill_ui/lib/src/widgets/platform_tile.dart': 106,
    'packages/remote_powerbill/lib/src/client/datasource/powerbill_api_client.dart':
        476,
    'packages/remote_powerbill/lib/src/client/datasource/powerbill_api_client_datasource.dart':
        159,
    'packages/remote_powerbill/lib/src/models/api_error.dart': 154,
    'packages/remote_powerbill/lib/src/models/powerbill.dart': 285,
  };

  /// Machine output and generated localisations are not hand-maintained.
  bool isGenerated(String path) =>
      path.endsWith('.g.dart') ||
      path.endsWith('.freezed.dart') ||
      path.endsWith('.drift.dart') ||
      // `flutter gen-l10n` output, wherever the ARB directory sits.
      path.contains('app_localizations') ||
      path.contains('/example/');

  /// The workspace root, found by walking up from wherever the test runs.
  Directory workspaceRoot() {
    var dir = Directory.current;
    while (!Directory('${dir.path}/packages').existsSync()) {
      final parent = dir.parent;
      if (parent.path == dir.path) {
        fail('could not find the workspace root from ${Directory.current}');
      }
      dir = parent;
    }
    return dir;
  }

  /// Every hand-written source file in the workspace, keyed by its path
  /// relative to the root, with its line count.
  Map<String, int> sourceFiles() {
    final root = workspaceRoot();
    final sizes = <String, int>{};
    for (final package in Directory('${root.path}/packages').listSync()) {
      final lib = Directory('${package.path}/lib');
      if (!lib.existsSync()) continue;
      for (final entity in lib.listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        final relative = entity.path.substring(root.path.length + 1);
        if (isGenerated(relative)) continue;
        sizes[relative] = entity.readAsLinesSync().length;
      }
    }
    return sizes;
  }

  late Map<String, int> sizes;

  setUpAll(() {
    sizes = sourceFiles();
    expect(
      sizes,
      isNotEmpty,
      reason: 'found no source files, so every check below is vacuous',
    );
  });

  test('a new file stays within $maxLines lines', () {
    final violations = [
      for (final entry in sizes.entries)
        if (!overBudget.containsKey(entry.key) && entry.value > maxLines)
          '${entry.key}: ${entry.value} lines (max $maxLines)',
    ]..sort();

    expect(
      violations,
      isEmpty,
      reason:
          'These files are over the size budget and are not grandfathered. '
          'Split them, or — if that is genuinely wrong for the file — add '
          'them to the list in this test with a note saying why:\n'
          '${violations.join('\n')}',
    );
  });

  test('a file already over budget does not grow', () {
    final violations = [
      for (final entry in overBudget.entries)
        if ((sizes[entry.key] ?? 0) > entry.value)
          '${entry.key}: ${sizes[entry.key]} lines, was ${entry.value}',
    ]..sort();

    expect(
      violations,
      isEmpty,
      reason:
          'These files were already over budget and have grown. The budget '
          'only ratchets down:\n${violations.join('\n')}',
    );
  });

  test('the backlog has no stale entries', () {
    final fixed = [
      for (final entry in overBudget.entries)
        if (!sizes.containsKey(entry.key))
          '${entry.key}: gone — remove it from the list'
        else if (sizes[entry.key]! <= maxLines)
          '${entry.key}: now ${sizes[entry.key]} lines — drop it',
    ]..sort();

    expect(
      fixed,
      isEmpty,
      reason: 'These files no longer need an exemption:\n${fixed.join('\n')}',
    );
  });

  test('only one file knows either backend URL', () {
    // A second copy is how a build ends up pointed somewhere nobody intended.
    // The release guarantee is enforced in one function; a literal pasted at a
    // call site walks straight past it.
    const owner = 'powerbill_environment.dart';
    // Assembled rather than written out, so this file does not match its own
    // search and need excluding from it.
    final needle = ['run', 'app'].join('.');
    final root = workspaceRoot();
    final offenders = <String>[];

    for (final entity in Directory(
      '${root.path}/packages',
    ).listSync(recursive: true)) {
      if (entity is! File) continue;
      final path = entity.path;
      if (!path.endsWith('.dart') && !path.endsWith('.json')) continue;
      if (path.contains('/build/') || path.contains('/.dart_tool/')) continue;
      if (path.endsWith(owner)) continue;
      if (entity.readAsStringSync().contains(needle)) offenders.add(path);
    }

    expect(
      offenders,
      isEmpty,
      reason: 'a backend URL appears outside $owner',
    );
  });
}
