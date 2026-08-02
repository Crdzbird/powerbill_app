import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';

class ThemeDemoPage extends StatefulWidget {
  const ThemeDemoPage({super.key});

  @override
  State<ThemeDemoPage> createState() => _ThemeDemoPageState();
}

class _ThemeDemoPageState extends State<ThemeDemoPage> {
  DaltonismEnum _type = DaltonismEnum.none;
  Severity _severity = Severity.complete;
  bool _useAdaptive = false;

  @override
  Widget build(BuildContext context) {
    final baseTheme = Theme.of(context);
    final correctedTheme = baseTheme.applyDaltonism(
      _type,
      severity: _severity,
    );

    final adaptiveScheme = _useAdaptive
        ? AdaptiveColorScheme.generate(
            seedColor: Colors.indigo,
            type: _type,
            brightness: baseTheme.brightness,
            severity: _severity,
          )
        : null;

    final displayTheme = _useAdaptive && adaptiveScheme != null
        ? baseTheme.copyWith(colorScheme: adaptiveScheme)
        : correctedTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Theme Correction')),
      body: Column(
        children: [
          _buildControls(),
          const Divider(),
          Expanded(
            child: Theme(
              data: displayTheme,
              child: Builder(
                builder: _buildThemePreview,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          DropdownButtonFormField<DaltonismEnum>(
            initialValue: _type,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Deficiency Type',
              border: OutlineInputBorder(),
              isDense: true,
            ),
            items: DaltonismEnum.values
                .map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: Text(e.displayName),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _type = v!),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SegmentedButton<Severity>(
                  segments: Severity.values
                      .map(
                        (s) => ButtonSegment(
                          value: s,
                          label: Text(s.name),
                        ),
                      )
                      .toList(),
                  selected: {_severity},
                  onSelectionChanged: (s) =>
                      setState(() => _severity = s.first),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            title: const Text('Use Adaptive ColorScheme'),
            subtitle: const Text(
              'Generates optimized hues instead of correcting',
            ),
            value: _useAdaptive,
            onChanged: (v) => setState(() => _useAdaptive = v),
          ),
        ],
      ),
    );
  }

  Widget _buildThemePreview(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Color Scheme Preview',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        _SchemeRow(label: 'Primary', color: scheme.primary),
        _SchemeRow(label: 'Secondary', color: scheme.secondary),
        _SchemeRow(label: 'Tertiary', color: scheme.tertiary),
        _SchemeRow(label: 'Error', color: scheme.error),
        _SchemeRow(label: 'Surface', color: scheme.surface),
        _SchemeRow(
          label: 'Primary Container',
          color: scheme.primaryContainer,
        ),
        _SchemeRow(
          label: 'Secondary Container',
          color: scheme.secondaryContainer,
        ),
        _SchemeRow(
          label: 'Tertiary Container',
          color: scheme.tertiaryContainer,
        ),
        const SizedBox(height: 16),
        Text(
          'Widget Samples',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: () {},
          child: const Text('Filled Button'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () {},
          child: const Text('Outlined Button'),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {},
          child: const Text('Elevated Button'),
        ),
        const SizedBox(height: 8),
        const TextField(
          decoration: InputDecoration(
            labelText: 'Text Field',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          title: const Text('Toggle'),
          value: true,
          onChanged: (_) {},
        ),
        const SizedBox(height: 8),
        Card(
          color: scheme.primaryContainer,
          child: ListTile(
            title: Text(
              'Card with primaryContainer',
              style: TextStyle(color: scheme.onPrimaryContainer),
            ),
            subtitle: Text(
              'Subtitle text',
              style: TextStyle(color: scheme.onPrimaryContainer),
            ),
          ),
        ),
      ],
    );
  }
}

class _SchemeRow extends StatelessWidget {
  const _SchemeRow({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade400),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Text(
            _hexString(color),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

  String _hexString(Color c) {
    final r = (c.r * 255).round().toRadixString(16).padLeft(2, '0');
    final g = (c.g * 255).round().toRadixString(16).padLeft(2, '0');
    final b = (c.b * 255).round().toRadixString(16).padLeft(2, '0');
    return '#$r$g$b'.toUpperCase();
  }
}
