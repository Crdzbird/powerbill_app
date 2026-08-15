import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/widgets/settings_value_row.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Which backend this build talks to, shown only when it can be anything but
/// production.
///
/// Someone puzzled by attestation behaving oddly should be able to see which
/// server they are on without reading logs — staging accepts development-signed
/// proofs and production refuses them, so "which one am I on" is the first
/// question worth answering.
///
/// Absent from release builds. Not hidden, not greyed: `kReleaseMode` is a
/// compile-time constant, so the tree shaker removes this whole widget from a
/// release binary, and there is nothing left to reveal the base URL.
class EnvironmentTile extends StatelessWidget {
  /// Creates the row.
  const EnvironmentTile({super.key});

  @override
  Widget build(BuildContext context) {
    if (kReleaseMode) return const SizedBox.shrink();

    final environment = DartEnvs().environment;
    return SettingsValueRow(
      label: 'Environment',
      value: Text(
        environment.name,
        style: context.textTheme.bodyMedium?.copyWith(
          color: environment == PowerbillEnvironment.production
              ? context.colorScheme.onSurfaceVariant
              : context.colorScheme.error,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
