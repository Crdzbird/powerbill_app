import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daltonism Package Demo')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Explore the daltonism package features',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          const _DemoTile(
            icon: Icons.visibility,
            title: 'Color Simulation',
            subtitle: 'See how colors appear under different '
                'color vision deficiencies',
            route: '/simulation',
          ),
          const _DemoTile(
            icon: Icons.contrast,
            title: 'WCAG Contrast Checker',
            subtitle: 'Check contrast ratios and WCAG '
                'compliance across deficiencies',
            route: '/contrast',
          ),
          const _DemoTile(
            icon: Icons.palette,
            title: 'Theme Correction',
            subtitle: 'Apply daltonism correction to '
                'Material 3 color schemes',
            route: '/theme',
          ),
          const _DemoTile(
            icon: Icons.color_lens,
            title: 'Accessible Palette',
            subtitle: 'Generate distinguishable color palettes '
                'and export them',
            route: '/palette',
          ),
          const _DemoTile(
            icon: Icons.quiz,
            title: 'Color Blindness Test',
            subtitle: 'Ishihara-style detection test with '
                'per-deficiency scoring',
            route: '/detection',
          ),
          const _DemoTile(
            icon: Icons.label,
            title: 'Color Namer & Validator',
            subtitle: 'Name colors and validate pair '
                'distinguishability',
            route: '/namer',
          ),
        ],
      ),
    );
  }
}

class _DemoTile extends StatelessWidget {
  const _DemoTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.route,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String route;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
