import 'dart:async';

import 'package:daltonism/src/daltonism/daltonism_datasource.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/extensions/theme_data_extension.dart';
import 'package:material_ui/material_ui.dart';

/// A widget that reactively rebuilds the theme whenever the user's color
/// vision deficiency preference changes.
///
/// Listens to both [DaltonismDatasource.daltonismStream] and
/// [DaltonismDatasource.severityStream] and passes a corrected
/// [ThemeData] to the [builder].
///
/// ```dart
/// DaltonismThemeBuilder(
///   datasource: daltonismDatasource,
///   baseTheme: ThemeData.light(),
///   builder: (context, theme) => MaterialApp(theme: theme, ...),
/// )
/// ```
class DaltonismThemeBuilder extends StatefulWidget {
  const DaltonismThemeBuilder({
    required this.datasource,
    required this.baseTheme,
    required this.builder,
    this.darkTheme,
    super.key,
  });

  /// The datasource that provides the current deficiency type and severity.
  final DaltonismDatasource datasource;

  /// The base light theme to correct.
  final ThemeData baseTheme;

  /// Optional dark theme to correct alongside the light theme.
  final ThemeData? darkTheme;

  /// Builder that receives the corrected theme(s).
  final Widget Function(
    BuildContext context,
    ThemeData lightTheme,
    ThemeData? darkTheme,
  )
  builder;

  @override
  State<DaltonismThemeBuilder> createState() => _DaltonismThemeBuilderState();
}

class _DaltonismThemeBuilderState extends State<DaltonismThemeBuilder> {
  late DaltonismEnum _type;
  late Severity _severity;
  StreamSubscription<DaltonismEnum>? _typeSub;
  StreamSubscription<Severity>? _severitySub;

  @override
  void initState() {
    super.initState();
    _syncAndSubscribe();
  }

  @override
  void didUpdateWidget(DaltonismThemeBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.datasource != widget.datasource) {
      unawaited(_typeSub?.cancel());
      unawaited(_severitySub?.cancel());
      _syncAndSubscribe();
    }
  }

  void _syncAndSubscribe() {
    _type = widget.datasource.daltonism;
    _severity = widget.datasource.severity;
    _typeSub = widget.datasource.daltonismStream.listen((type) {
      if (type != _type) setState(() => _type = type);
    });
    _severitySub = widget.datasource.severityStream.listen((severity) {
      if (severity != _severity) setState(() => _severity = severity);
    });
  }

  @override
  void dispose() {
    unawaited(_typeSub?.cancel());
    unawaited(_severitySub?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final light = widget.baseTheme.applyDaltonism(_type, severity: _severity);
    final dark = widget.darkTheme?.applyDaltonism(_type, severity: _severity);
    return widget.builder(context, light, dark);
  }
}
