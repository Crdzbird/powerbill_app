import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';

class DetectionTestPage extends StatefulWidget {
  const DetectionTestPage({super.key});

  @override
  State<DetectionTestPage> createState() => _DetectionTestPageState();
}

class _DetectionTestPageState extends State<DetectionTestPage> {
  final _answers = <int, String>{};
  final _controllers = <int, TextEditingController>{};
  DetectionResult? _result;

  @override
  void initState() {
    super.initState();
    for (final plate in ColorBlindnessTest.plates) {
      _controllers[plate.id] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _evaluate() {
    final answers = <int, String?>{};
    for (final plate in ColorBlindnessTest.plates) {
      answers[plate.id] = _controllers[plate.id]?.text;
    }
    setState(() {
      _result = ColorBlindnessTest.evaluate(answers);
    });
  }

  void _reset() {
    for (final c in _controllers.values) {
      c.clear();
    }
    setState(() {
      _answers.clear();
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Color Blindness Test'),
        actions: [
          TextButton(onPressed: _reset, child: const Text('Reset')),
        ],
      ),
      body: _result != null ? _buildResults() : _buildTest(),
      bottomNavigationBar: _result == null
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton(
                  onPressed: _evaluate,
                  child: const Text('Evaluate Results'),
                ),
              ),
            )
          : null,
    );
  }

  Widget _buildTest() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: ColorBlindnessTest.plates.length,
      itemBuilder: (context, index) {
        final plate = ColorBlindnessTest.plates[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Plate ${plate.id}',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  plate.description,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                _PlatePreview(plate: plate),
                const SizedBox(height: 12),
                TextField(
                  controller: _controllers[plate.id],
                  decoration: const InputDecoration(
                    labelText: 'What number/shape do you see?',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  onChanged: (v) => _answers[plate.id] = v,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildResults() {
    final result = _result!;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(
                  result.suggestedType == DaltonismEnum.none
                      ? Icons.check_circle
                      : Icons.info,
                  size: 48,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
                const SizedBox(height: 12),
                Text(
                  result.suggestedType.displayName,
                  style: Theme.of(
                    context,
                  ).textTheme.headlineSmall?.copyWith(
                    color:
                        Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  result.suggestedType.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color:
                        Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Confidence: '
                  '${(result.confidence * 100).toStringAsFixed(0)}%',
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(
                    color:
                        Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Score Breakdown',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        ...result.scores.entries
            .where((e) => e.key != DaltonismEnum.none)
            .map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text(e.key.displayName)),
                        Text(
                          '${(e.value * 100).toStringAsFixed(0)}%',
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: e.value,
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerHighest,
                    ),
                  ],
                ),
              ),
            ),
        const SizedBox(height: 16),
        OutlinedButton(
          onPressed: _reset,
          child: const Text('Take Test Again'),
        ),
      ],
    );
  }
}

class _PlatePreview extends StatelessWidget {
  const _PlatePreview({required this.plate});

  final TestPlate plate;

  @override
  Widget build(BuildContext context) {
    // Render a simplified dot-pattern plate
    return Container(
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: plate.backgroundColor,
      ),
      alignment: Alignment.center,
      child: Text(
        plate.expectedAnswer,
        style: TextStyle(
          color: plate.dotColor,
          fontSize: 48,
          fontWeight: FontWeight.w900,
          letterSpacing: 4,
        ),
      ),
    );
  }
}
