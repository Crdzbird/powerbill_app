import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';

class ContrastCheckerPage extends StatefulWidget {
  const ContrastCheckerPage({super.key});

  @override
  State<ContrastCheckerPage> createState() => _ContrastCheckerPageState();
}

class _ContrastCheckerPageState extends State<ContrastCheckerPage> {
  Color _foreground = Colors.black;
  Color _background = Colors.white;

  static const List<Color> _presetColors = [
    Colors.black,
    Colors.white,
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.orange,
    Colors.purple,
    Colors.grey,
    Colors.indigo,
    Colors.teal,
    Colors.pink,
  ];

  @override
  Widget build(BuildContext context) {
    final result = ContrastResult.check(_foreground, _background);
    final worstCase = ContrastResult.worstCase(_foreground, _background);

    return Scaffold(
      appBar: AppBar(title: const Text('WCAG Contrast Checker')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildPreview(result),
          const SizedBox(height: 16),
          _buildColorPicker('Foreground', _foreground, (c) {
            setState(() => _foreground = c);
          }),
          const SizedBox(height: 12),
          _buildColorPicker('Background', _background, (c) {
            setState(() => _background = c);
          }),
          const SizedBox(height: 16),
          _buildResultCard('Normal Vision', result),
          const SizedBox(height: 8),
          _buildResultCard(
            'Worst Case (${worstCase.daltonismType.displayName})',
            worstCase,
          ),
          const SizedBox(height: 16),
          Text(
            'All Deficiency Types',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          ..._buildAllResults(),
        ],
      ),
    );
  }

  Widget _buildPreview(ContrastResult result) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          Text(
            'Sample Text',
            style: TextStyle(
              color: _foreground,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'The quick brown fox jumps over the lazy dog.',
            style: TextStyle(color: _foreground, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Text(
            'Ratio: ${result.ratio.toStringAsFixed(2)}:1',
            style: TextStyle(
              color: _foreground,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorPicker(
    String label,
    Color current,
    ValueChanged<Color> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: _presetColors.map((color) {
            final isSelected =
                (color.r - current.r).abs() < 0.01 &&
                (color.g - current.g).abs() < 0.01 &&
                (color.b - current.b).abs() < 0.01;
            return GestureDetector(
              onTap: () => onChanged(color),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey.shade300,
                    width: isSelected ? 3 : 1,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildResultCard(String title, ContrastResult result) {
    final levelColor = switch (result.level) {
      WcagLevel.aaa => Colors.green,
      WcagLevel.aa || WcagLevel.aaaLarge => Colors.lightGreen,
      WcagLevel.aaLarge => Colors.orange,
      WcagLevel.fail => Colors.red,
    };

    final levelLabel = switch (result.level) {
      WcagLevel.aaa => 'AAA',
      WcagLevel.aaaLarge => 'AAA (large)',
      WcagLevel.aa => 'AA',
      WcagLevel.aaLarge => 'AA (large)',
      WcagLevel.fail => 'FAIL',
    };

    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text('Ratio: ${result.ratio.toStringAsFixed(2)}:1'),
        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: levelColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            levelLabel,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildAllResults() {
    final all = ContrastResult.checkAll(_foreground, _background);
    return all.entries
        .map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: _buildResultCard(e.key.displayName, e.value),
          ),
        )
        .toList();
  }
}
