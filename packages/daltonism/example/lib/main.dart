import 'package:daltonism_example/pages/color_namer_page.dart';
import 'package:daltonism_example/pages/color_simulation_page.dart';
import 'package:daltonism_example/pages/contrast_checker_page.dart';
import 'package:daltonism_example/pages/detection_test_page.dart';
import 'package:daltonism_example/pages/home_page.dart';
import 'package:daltonism_example/pages/palette_page.dart';
import 'package:daltonism_example/pages/theme_demo_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DaltonismExampleApp());
}

class DaltonismExampleApp extends StatelessWidget {
  const DaltonismExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daltonism Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomePage(),
        '/simulation': (_) => const ColorSimulationPage(),
        '/contrast': (_) => const ContrastCheckerPage(),
        '/theme': (_) => const ThemeDemoPage(),
        '/palette': (_) => const PalettePage(),
        '/detection': (_) => const DetectionTestPage(),
        '/namer': (_) => const ColorNamerPage(),
      },
    );
  }
}
