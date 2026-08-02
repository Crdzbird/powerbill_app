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
void main() {
  const maxLines = 100;

  /// Paths are relative to the workspace root.
  const overBudget = <String, int>{
    'packages/app/lib/main_development.dart': 104,
    'packages/app/lib/main_production.dart': 104,
    'packages/app/lib/main_staging.dart': 104,
    'packages/app/lib/models/extensions/build_context_extension.dart': 284,
    'packages/app/lib/models/extensions/color_extension.dart': 249,
    'packages/app/lib/presentation/app/screen/app_screen.dart': 122,
    'packages/app/lib/presentation/best_hours/view/best_hours_view.dart': 191,
    'packages/app/lib/presentation/best_hours/widgets/best_window_card.dart': 160,
    'packages/app/lib/presentation/compare/cubit/compare_state.dart': 104,
    'packages/app/lib/presentation/compare/view/compare_view.dart': 291,
    'packages/app/lib/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart': 137,
    'packages/app/lib/presentation/dashboard/view/responsive/responsive_dashboard.dart': 110,
    'packages/app/lib/presentation/day_trend/widgets/trend_chart.dart': 200,
    'packages/app/lib/presentation/day_trend/widgets/trend_grid.dart': 122,
    'packages/app/lib/presentation/history/cubit/history_state.dart': 116,
    'packages/app/lib/presentation/history/view/history_view.dart': 300,
    'packages/app/lib/presentation/history/widgets/month_grid.dart': 209,
    'packages/app/lib/presentation/settings/cubit/onesignal/onesignal_cubit.dart': 175,
    'packages/app/lib/presentation/settings/settings_screen.dart': 116,
    'packages/app/lib/presentation/widgets/fading_edge_scrollview.dart': 315,
    'packages/app/lib/presentation/widgets/html/generic_webview.dart': 115,
    'packages/app/lib/presentation/widgets/html/webview_builder.dart': 102,
    'packages/app/lib/presentation/widgets/marquee_text.dart': 272,
    'packages/app/lib/presentation/widgets/platform_elevated_button.dart': 288,
    'packages/app/lib/presentation/widgets/platform_outline_button.dart': 292,
    'packages/app/lib/presentation/widgets/platform_text_button.dart': 216,
    'packages/app/lib/presentation/widgets/platform_tile.dart': 114,
    'packages/daltonism/lib/src/adaptive/adaptive_color_scheme.dart': 125,
    'packages/daltonism/lib/src/color_transform/color_matrix.dart': 131,
    'packages/daltonism/lib/src/color_transform/color_transform.dart': 138,
    'packages/daltonism/lib/src/contrast/wcag_contrast.dart': 130,
    'packages/daltonism/lib/src/detection/color_blindness_test.dart': 293,
    'packages/daltonism/lib/src/enum/daltonism_enum.dart': 242,
    'packages/daltonism/lib/src/export/palette_exporter.dart': 108,
    'packages/daltonism/lib/src/extensions/color_extension.dart': 130,
    'packages/daltonism/lib/src/naming/color_namer.dart': 145,
    'packages/daltonism/lib/src/palette/accessible_palette.dart': 129,
    'packages/daltonism/lib/src/substitution/color_substitution.dart': 156,
    'packages/daltonism/lib/src/utils/color_parsing.dart': 140,
    'packages/daltonism/lib/src/widgets/daltonism_animated_filter.dart': 103,
    'packages/daltonism/lib/src/widgets/daltonism_debug_overlay.dart': 234,
    'packages/daltonism/lib/src/widgets/daltonism_image_filter.dart': 107,
    'packages/dart_envs/lib/src/dart_envs.dart': 103,
    'packages/extensive_extensions/lib/src/extensions/string_extension.dart': 118,
    'packages/local_notification/lib/src/local_notification/local_notification.dart': 124,
    'packages/local_powerbill/lib/src/datasource/powerbill/powerbill_dao.dart': 345,
    'packages/local_powerbill/lib/src/extension/powerbill_entity_extension.dart': 103,
    'packages/local_powerbill/lib/src/extension/powerbill_list_entity_extension.dart': 130,
    'packages/local_powerbill/lib/src/planner/price_window.dart': 165,
    'packages/powerbill_repository/lib/src/powerbill_repository.dart': 119,
    'packages/powerbill_repository/lib/src/powerbill_usecase.dart': 250,
    'packages/remote_powerbill/lib/src/client/datasource/powerbill_api_client.dart': 283,
    'packages/remote_powerbill/lib/src/client/datasource/powerbill_api_client_datasource.dart': 118,
    'packages/remote_powerbill/lib/src/models/api_error.dart': 155,
    'packages/remote_powerbill/lib/src/models/powerbill.dart': 271,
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
      reason:
          'These files no longer need an exemption:\n${fixed.join('\n')}',
    );
  });
}
