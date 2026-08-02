import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PalettePage extends StatefulWidget {
  const PalettePage({super.key});

  @override
  State<PalettePage> createState() => _PalettePageState();
}

class _PalettePageState extends State<PalettePage> {
  DaltonismEnum _type = DaltonismEnum.deuteranopia;
  int _count = 6;
  String _exportFormat = 'hex';

  late List<Color> _palette;

  @override
  void initState() {
    super.initState();
    _regenerate();
  }

  void _regenerate() {
    _palette = AccessiblePalette.generate(
      _type,
      count: _count,
    );
  }

  @override
  Widget build(BuildContext context) {
    final safe = ColorSubstitution.safeColorsFor(_type);

    return Scaffold(
      appBar: AppBar(title: const Text('Accessible Palette')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildControls(),
          const SizedBox(height: 16),
          Text(
            'Generated Palette',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          _buildPaletteRow(_palette),
          const SizedBox(height: 8),
          _buildDistinguishableCheck(),
          const SizedBox(height: 16),
          Text(
            'Curated Safe Colors (Wong 2011)',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          _buildPaletteRow(safe),
          const SizedBox(height: 16),
          _buildExportSection(),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Column(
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
          onChanged: (v) => setState(() {
            _type = v!;
            _regenerate();
          }),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Text('Colors: $_count'),
            Expanded(
              child: Slider(
                value: _count.toDouble(),
                min: 2,
                max: 12,
                divisions: 10,
                label: '$_count',
                onChanged: (v) => setState(() {
                  _count = v.round();
                  _regenerate();
                }),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPaletteRow(List<Color> colors) {
    return SizedBox(
      height: 60,
      child: Row(
        children: colors
            .map(
              (c) => Expanded(
                child: Tooltip(
                  message: ColorNamer.name(c),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: c,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildDistinguishableCheck() {
    final distinguishable = AccessiblePalette.areDistinguishable(
      _palette,
      _type,
    );

    return Row(
      children: [
        Icon(
          distinguishable ? Icons.check_circle : Icons.warning,
          color: distinguishable ? Colors.green : Colors.orange,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          distinguishable
              ? 'All colors are distinguishable under '
                  '${_type.displayName}'
              : 'Some colors may be confusable under '
                  '${_type.displayName}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildExportSection() {
    final exported = switch (_exportFormat) {
      'hex' => PaletteExporter.toHex(_palette).join('\n'),
      'css' => PaletteExporter.toCssVariables(_palette),
      'scss' => PaletteExporter.toScssVariables(_palette),
      'dart' => PaletteExporter.toDartLiteral(_palette),
      'json' => PaletteExporter.toJson(_palette),
      'tailwind' => PaletteExporter.toTailwindConfig(_palette),
      'rgb' => PaletteExporter.toRgb(_palette).join('\n'),
      _ => '',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Export',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Spacer(),
            DropdownButton<String>(
              value: _exportFormat,
              items: const [
                DropdownMenuItem(value: 'hex', child: Text('Hex')),
                DropdownMenuItem(value: 'css', child: Text('CSS')),
                DropdownMenuItem(value: 'scss', child: Text('SCSS')),
                DropdownMenuItem(value: 'dart', child: Text('Dart')),
                DropdownMenuItem(value: 'json', child: Text('JSON')),
                DropdownMenuItem(
                  value: 'tailwind',
                  child: Text('Tailwind'),
                ),
                DropdownMenuItem(value: 'rgb', child: Text('RGB')),
              ],
              onChanged: (v) => setState(() => _exportFormat = v!),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
          ),
          child: SelectableText(
            exported,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 12,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: exported));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Copied to clipboard')),
              );
            },
            icon: const Icon(Icons.copy, size: 16),
            label: const Text('Copy'),
          ),
        ),
      ],
    );
  }
}
