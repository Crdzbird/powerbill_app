import 'dart:math';

import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';

class ColorNamerPage extends StatefulWidget {
  const ColorNamerPage({super.key});

  @override
  State<ColorNamerPage> createState() => _ColorNamerPageState();
}

class _ColorNamerPageState extends State<ColorNamerPage> {
  double _hue = 0;
  double _saturation = 0.7;
  double _lightness = 0.5;

  Color _colorA = Colors.red;
  Color _colorB = Colors.green;

  @override
  Widget build(BuildContext context) {
    final pickedColor = HSLColor.fromAHSL(
      1,
      _hue,
      _saturation,
      _lightness,
    ).toColor();

    final nameResult = ColorNamer.nameWithConfidence(pickedColor);
    final pairResult = ColorPairValidator.validate(_colorA, _colorB);

    return Scaffold(
      appBar: AppBar(title: const Text('Color Namer & Validator')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Color Namer',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Container(
            height: 80,
            decoration: BoxDecoration(
              color: pickedColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade400),
            ),
            alignment: Alignment.center,
            child: Text(
              nameResult.name,
              style: TextStyle(
                color: _textColor(pickedColor),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Distance: ${nameResult.distance.toStringAsFixed(1)}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          _buildSlider('Hue', _hue, 0, 360, (v) {
            setState(() => _hue = v);
          }),
          _buildSlider('Saturation', _saturation, 0, 1, (v) {
            setState(() => _saturation = v);
          }),
          _buildSlider('Lightness', _lightness, 0, 1, (v) {
            setState(() => _lightness = v);
          }),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),
          Text(
            'Color Pair Validator',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildColorButton(
                  'Color A',
                  _colorA,
                  () => _randomizeColor((c) => _colorA = c),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildColorButton(
                  'Color B',
                  _colorB,
                  () => _randomizeColor((c) => _colorB = c),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        pairResult.isSafe
                            ? Icons.check_circle
                            : Icons.warning,
                        color: pairResult.isSafe
                            ? Colors.green
                            : Colors.orange,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        pairResult.isSafe
                            ? 'Safe pair — distinguishable '
                                'under all deficiencies'
                            : 'Confusable under '
                                '${pairResult.confusableUnder.length} '
                                'deficiency type(s)',
                        style:
                            Theme.of(context).textTheme.titleSmall,
                      ),
                    ],
                  ),
                  if (!pairResult.isSafe) ...[
                    const SizedBox(height: 12),
                    ...pairResult.confusableUnder.map(
                      (type) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.remove_red_eye,
                              size: 16,
                              color: Colors.orange,
                            ),
                            const SizedBox(width: 8),
                            Text(type.displayName),
                            const Spacer(),
                            Text(
                              'dist: ${pairResult.distances[type]
                                  ?.toStringAsFixed(1)}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Text(
                    'Suggested substitutions',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 8),
                  if (pairResult.confusableUnder.isNotEmpty)
                    ..._buildSubstitutionSuggestions()
                  else
                    Text(
                      'No substitutions needed',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlider(
    String label,
    double value,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: Text(
            '$label: ${value.toStringAsFixed(max > 1 ? 0 : 2)}',
          ),
        ),
        Expanded(
          child: Slider(
            value: value,
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildColorButton(
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade400),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                color: _textColor(color),
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              ColorNamer.name(color),
              style: TextStyle(
                color: _textColor(color),
                fontSize: 11,
              ),
            ),
            Text(
              'Tap to randomize',
              style: TextStyle(
                color: _textColor(color).withValues(alpha: 0.6),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSubstitutionSuggestions() {
    final types = ColorPairValidator.validate(_colorA, _colorB)
        .confusableUnder;

    if (types.isEmpty) return [];

    final type = types.first;
    final sugA = ColorSubstitution.suggest(_colorA, type);
    final sugB = ColorSubstitution.suggest(_colorB, type);

    return [
      Row(
        children: [
          _SmallSwatch(color: _colorA),
          const Icon(Icons.arrow_forward, size: 16),
          _SmallSwatch(color: sugA),
          const SizedBox(width: 4),
          Text(ColorNamer.name(sugA)),
        ],
      ),
      const SizedBox(height: 4),
      Row(
        children: [
          _SmallSwatch(color: _colorB),
          const Icon(Icons.arrow_forward, size: 16),
          _SmallSwatch(color: sugB),
          const SizedBox(width: 4),
          Text(ColorNamer.name(sugB)),
        ],
      ),
    ];
  }

  void _randomizeColor(void Function(Color) setter) {
    final rng = Random();
    setState(() {
      setter(
        HSLColor.fromAHSL(
          1,
          rng.nextDouble() * 360,
          0.5 + rng.nextDouble() * 0.5,
          0.3 + rng.nextDouble() * 0.4,
        ).toColor(),
      );
    });
  }

  Color _textColor(Color bg) {
    final luminance =
        0.2126 * bg.r + 0.7152 * bg.g + 0.0722 * bg.b;
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}

class _SmallSwatch extends StatelessWidget {
  const _SmallSwatch({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.grey.shade400),
      ),
    );
  }
}
