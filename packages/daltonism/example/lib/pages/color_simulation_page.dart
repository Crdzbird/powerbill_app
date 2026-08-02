import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';

class ColorSimulationPage extends StatefulWidget {
  const ColorSimulationPage({super.key});

  @override
  State<ColorSimulationPage> createState() => _ColorSimulationPageState();
}

class _ColorSimulationPageState extends State<ColorSimulationPage> {
  DaltonismEnum _selectedType = DaltonismEnum.none;
  Severity _severity = Severity.complete;

  static const List<({String name, Color color})> _sampleColors = [
    (name: 'Red', color: Colors.red),
    (name: 'Green', color: Colors.green),
    (name: 'Blue', color: Colors.blue),
    (name: 'Yellow', color: Colors.yellow),
    (name: 'Orange', color: Colors.orange),
    (name: 'Purple', color: Colors.purple),
    (name: 'Cyan', color: Colors.cyan),
    (name: 'Pink', color: Colors.pink),
    (name: 'Teal', color: Colors.teal),
    (name: 'Amber', color: Colors.amber),
    (name: 'Indigo', color: Colors.indigo),
    (name: 'Lime', color: Colors.lime),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color Simulation')),
      body: Column(
        children: [
          _buildControls(),
          const Divider(),
          Expanded(child: _buildColorGrid()),
          _buildSimulatorPreview(),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Deficiency Type',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<DaltonismEnum>(
            initialValue: _selectedType,
            isExpanded: true,
            decoration: const InputDecoration(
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
            onChanged: (v) => setState(() => _selectedType = v!),
          ),
          if (_selectedType != DaltonismEnum.none) ...[
            const SizedBox(height: 12),
            Text(
              _selectedType.description,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                'Severity',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const Spacer(),
              SegmentedButton<Severity>(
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
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColorGrid() {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.4,
      ),
      itemCount: _sampleColors.length,
      itemBuilder: (context, index) {
        final sample = _sampleColors[index];
        final original = sample.color;
        final simulated = ColorTransform.simulate(
          original,
          _selectedType,
          severity: _severity,
        );
        final corrected = ColorTransform.correct(
          original,
          _selectedType,
          severity: _severity,
        );

        return Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        color: original,
                        alignment: Alignment.center,
                        child: Text(
                          'Orig',
                          style: TextStyle(
                            color: _textColor(original),
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        color: simulated,
                        alignment: Alignment.center,
                        child: Text(
                          'Sim',
                          style: TextStyle(
                            color: _textColor(simulated),
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        color: corrected,
                        alignment: Alignment.center,
                        child: Text(
                          'Fix',
                          style: TextStyle(
                            color: _textColor(corrected),
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(4),
                child: Text(
                  sample.name,
                  style: const TextStyle(fontSize: 11),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSimulatorPreview() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DaltonismSimulator Widget Preview',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          DaltonismSimulator(
            type: _selectedType,
            severity: _severity,
            child: Row(
              children: [
                for (final c in [
                  Colors.red,
                  Colors.orange,
                  Colors.yellow,
                  Colors.green,
                  Colors.blue,
                  Colors.purple,
                ])
                  Expanded(child: Container(height: 40, color: c)),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'This rainbow is filtered through DaltonismSimulator',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Color _textColor(Color bg) {
    final luminance =
        0.2126 * bg.r + 0.7152 * bg.g + 0.0722 * bg.b;
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}
