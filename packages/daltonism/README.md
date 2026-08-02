# Daltonism

[![style: very good analysis][very_good_analysis_badge]][very_good_analysis_link]
[![License: MIT][license_badge]][license_link]

A Flutter package for color vision deficiency simulation, correction, and accessible theming. Supports all 8 major types of color blindness with WCAG contrast checking, palette generation, theme adaptation, and developer tooling.

## Features

- **Color Simulation** &mdash; See how any color appears under protanopia, deuteranopia, tritanopia, achromatopsia, and their anomalous variants using Brettel/Machado matrices with proper sRGB gamma handling.
- **Color Correction** &mdash; Daltonize algorithm shifts lost color information into perceivable channels.
- **Theme Adaptation** &mdash; Apply corrections or simulations to entire `ColorScheme` and `ThemeData` with one method call.
- **Adaptive ColorScheme** &mdash; Generate Material 3 color schemes from a seed color, pre-optimized for a specific deficiency.
- **WCAG Contrast Checker** &mdash; Check contrast ratios and AA/AAA compliance across all deficiency types, including worst-case analysis.
- **Accessible Palette Generator** &mdash; Generate color palettes whose colors remain distinguishable under any deficiency.
- **Color Pair Validator** &mdash; Check whether two colors are confusable and under which deficiency types.
- **Color Blindness Detection Test** &mdash; Ishihara-style test plates with evaluation and per-type scoring.
- **Safe Color Substitutions** &mdash; Pre-built maps of dangerous-to-safe color replacements, plus the Wong (2011) universal palette.
- **Color Naming** &mdash; Map any color to a human-readable name from 80+ curated entries.
- **Color Parsing** &mdash; Parse hex (`#FF5733`), `rgb()`, `rgba()`, `hsl()`, and `hsla()` strings.
- **Perceptual Color Distance** &mdash; Euclidean, weighted, and CIE76 Delta E metrics, including under-deficiency distance.
- **Palette Export** &mdash; Export palettes to hex, CSS, SCSS, Tailwind, Dart, JSON, and RGB formats.
- **MaterialColor Swatch Generator** &mdash; Generate accessible `MaterialColor` and `MaterialAccentColor` swatches.
- **Platform Accessibility** &mdash; Detect OS-level settings (inverted colors, high contrast, bold text) to avoid double-correction.
- **Developer Tooling** &mdash; Debug overlay, simulation widgets, animated transitions, and `InheritedWidget` scope.
- **Zero Dependencies** &mdash; Only depends on Flutter SDK. No third-party packages.

## Installation

```yaml
dependencies:
  daltonism:
    path: packages/daltonism  # or publish to pub.dev
```

## Quick Start

### Simulate and correct colors

```dart
import 'package:daltonism/daltonism.dart';

// Simulate how red looks to someone with deuteranopia
final simulated = Colors.red.simulate(DaltonismEnum.deuteranopia);

// Correct a color so it's distinguishable for a deuteranope
final corrected = Colors.red.correct(DaltonismEnum.deuteranopia);

// Also works with the static API
final sim = ColorTransform.simulate(Colors.red, DaltonismEnum.deuteranopia);
final cor = ColorTransform.correct(Colors.red, DaltonismEnum.deuteranopia);
```

### Adapt an entire theme

```dart
// Correct a theme for a specific deficiency
final theme = ThemeData.light().applyDaltonism(DaltonismEnum.protanopia);

// Or simulate how the theme looks to an affected user
final preview = ThemeData.light().simulateDaltonism(DaltonismEnum.protanopia);

// Generate an optimized scheme from scratch
final scheme = AdaptiveColorScheme.generate(
  seedColor: Colors.indigo,
  type: DaltonismEnum.deuteranopia,
);
```

### Check WCAG contrast

```dart
final result = ContrastResult.check(
  Colors.blue,
  Colors.white,
  type: DaltonismEnum.tritanopia,
);
print(result.ratio);     // e.g. 3.8
print(result.passesAA);  // false
print(result.level);     // WcagLevel.aaLarge

// Find the worst-case deficiency for a color pair
final worst = ContrastResult.worstCase(Colors.blue, Colors.white);
print(worst.daltonismType.displayName);
```

### Validate color pairs

```dart
final result = ColorPairValidator.validate(Colors.red, Colors.green);
print(result.isSafe);          // false
print(result.confusableUnder); // [deuteranopia, deuteranomaly, ...]
```

### Generate accessible palettes

```dart
final palette = AccessiblePalette.generate(
  DaltonismEnum.deuteranopia,
  count: 6,
);

// Check distinguishability
print(palette.areDistinguishable(DaltonismEnum.deuteranopia)); // true

// Export
print(palette.toHex());
print(palette.toCssVariables());
```

### Persist user preference

```dart
// Implement the storage interface with your preferred backend
class MyStorage implements DaltonismStorage {
  @override
  Future<void> write(String key, String value) async { /* ... */ }
  @override
  String? read(String key) { /* ... */ }
  @override
  Stream<String?> listen(String key) { /* ... */ }
}

final daltonism = Daltonism(MyStorage());
await daltonism.changeDaltonism(DaltonismEnum.deuteranopia);
await daltonism.changeSeverity(Severity.moderate);

// Or use InMemoryDaltonismStorage for testing
final testDaltonism = Daltonism(InMemoryDaltonismStorage());
```

## Widgets

### DaltonismSimulator

Wraps a subtree with a GPU-accelerated color filter to simulate a deficiency:

```dart
DaltonismSimulator(
  type: DaltonismEnum.deuteranopia,
  severity: Severity.complete,
  child: MyContent(),
)
```

### DaltonismAnimatedFilter

Smoothly animates between deficiency simulations:

```dart
DaltonismAnimatedFilter(
  type: currentType, // change this to animate
  duration: Duration(milliseconds: 500),
  child: MyContent(),
)
```

### DaltonismImageFilter

Applies simulation or correction to images and decorated containers:

```dart
DaltonismImageFilter(
  type: DaltonismEnum.protanopia,
  mode: DaltonismFilterMode.correct,
  child: Image.asset('chart.png'),
)
```

### DaltonismThemeBuilder

Reactively rebuilds the theme when preferences change:

```dart
DaltonismThemeBuilder(
  datasource: daltonismDatasource,
  baseTheme: ThemeData.light(),
  darkTheme: ThemeData.dark(),
  builder: (context, lightTheme, darkTheme) => MaterialApp(
    theme: lightTheme,
    darkTheme: darkTheme,
  ),
)
```

### DaltonismScope

Shares deficiency type and severity down the widget tree:

```dart
DaltonismScope(
  type: DaltonismEnum.deuteranopia,
  severity: Severity.complete,
  child: MyApp(),
)

// In a descendant:
final scope = DaltonismScope.of(context);
final corrected = myColor.correct(scope.type);
```

### DaltonismDebugOverlay

Floating developer panel for testing all deficiency types in real time:

```dart
DaltonismDebugOverlay(
  enabled: kDebugMode,
  child: MyApp(),
)
```

## Extensions

### On `Color`

```dart
color.simulate(type)           // Simulate deficiency
color.correct(type)            // Correct for deficiency
color.colorName                // "salmon", "teal", etc.
color.relativeLuminance        // WCAG luminance
color.contrastRatio(other)     // WCAG contrast ratio
color.passesAA(other)          // WCAG AA check
color.passesAAA(other)         // WCAG AAA check
color.isDistinguishableFrom(other, type)
color.readableForeground       // Best black/white for this bg
color.readableForegroundFor(type)
color.isLight / color.isDark
color.toHex() / color.toRgbString()
color.grayscale / color.inverted
```

### On `List<Color>`

```dart
colors.areDistinguishable(type)
colors.validatePalette()
colors.simulateAll(type)
colors.correctAll(type)
colors.toHex() / colors.toCssVariables() / colors.toDartLiteral()
colors.toJsonPalette() / colors.toScssVariables()
colors.toTailwindConfig() / colors.toRgbStrings()
```

### On `ColorScheme`

```dart
scheme.applyDaltonism(type)     // Correct all colors
scheme.simulateDaltonism(type)  // Simulate how it looks
```

### On `ThemeData`

```dart
theme.applyDaltonism(type)      // Correct theme
theme.simulateDaltonism(type)   // Simulate theme
```

## Utilities

| Class | Purpose |
|-------|---------|
| `ColorTransform` | `simulate()`, `correct()`, `colorFilterMatrix()` |
| `ColorMatrix` | Raw 3x3 Brettel/Machado matrices and correction shifts |
| `ContrastResult` | WCAG contrast checking with `check()`, `checkAll()`, `worstCase()` |
| `ColorPairValidator` | `validate()` pairs, `validatePalette()` for lists |
| `ColorSubstitution` | `substitutionsFor()`, `suggest()`, `safeColorsFor()` |
| `ColorNamer` | `name()`, `nameWithConfidence()` |
| `ColorParsing` | `tryParseHex()`, `tryParseRgb()`, `tryParseHsl()`, `tryParse()` |
| `ColorDistance` | `euclidean()`, `weighted()`, `deltaE()`, `underDeficiency()`, `similarity()` |
| `AccessibleForeground` | `onBackground()`, `onBackgroundFor()`, `bestForeground()`, `minimumFontSizeForAA()` |
| `AccessiblePalette` | `generate()`, `areDistinguishable()` |
| `AccessibleSwatch` | `generate()` MaterialColor, `generateAccent()` |
| `AdaptiveColorScheme` | `generate()`, `generatePair()` |
| `PaletteExporter` | Export to hex, CSS, SCSS, Tailwind, Dart, JSON, RGB |
| `ColorBlindnessTest` | `plates`, `evaluate()` |
| `PlatformAccessibility` | OS-level accessibility queries |

## Enums

### DaltonismEnum

| Value | Display Name | Cone | Axis |
|-------|-------------|------|------|
| `none` | Normal Vision | &mdash; | &mdash; |
| `protanomaly` | Red-weak | L-cone | Red-green |
| `deuteranomaly` | Green-weak | M-cone | Red-green |
| `tritanomaly` | Blue-weak | S-cone | Blue-yellow |
| `protanopia` | Red-blind | L-cone | Red-green |
| `deuteranopia` | Green-blind | M-cone | Red-green |
| `tritanopia` | Blue-blind | S-cone | Blue-yellow |
| `achromatopsia` | Monochrome | All | &mdash; |
| `achromatomaly` | Partial mono | All | &mdash; |

Helpers: `displayName`, `shortName`, `description`, `isAnomalous`, `isComplete`, `isRedGreen`, `isBlueYellow`, `isMonochromacy`, `isActive`, `affectedCone`, `prevalenceMale`, `prevalenceFemale`, `counterpart`, `relatedTypes`.

Static lists: `activeTypes`, `anomalousTypes`, `completeTypes`, `redGreenTypes`, `blueYellowTypes`.

### Severity

| Value | Factor | Percentage |
|-------|--------|-----------|
| `mild` | 0.25 | 25% |
| `moderate` | 0.50 | 50% |
| `strong` | 0.75 | 75% |
| `complete` | 1.00 | 100% |

Helpers: `displayName`, `percentage`, `isMild`, `isComplete`, `stronger`, `weaker`, `Severity.fromFactor()`.

## Architecture

```
lib/
  daltonism.dart                                # Barrel exports (30 files)
  src/
    adaptive/adaptive_color_scheme.dart         # Optimized scheme generator
    color_transform/color_matrix.dart           # Brettel/Machado matrices
    color_transform/color_transform.dart        # simulate / correct / filter
    contrast/wcag_contrast.dart                 # WCAG AA/AAA checker
    daltonism/daltonism_datasource.dart          # Storage interface + datasource
    daltonism/daltonism.dart                     # Preference implementation
    detection/color_blindness_test.dart          # Ishihara-style test
    enum/daltonism_enum.dart                     # 9 deficiency types + ConeType
    enum/severity_enum.dart                      # 4 severity levels
    export/palette_exporter.dart                # Multi-format export
    extensions/color_extension.dart             # Color extensions
    extensions/color_list_extension.dart        # List<Color> extensions
    extensions/color_scheme_extension.dart      # ColorScheme extensions
    extensions/theme_data_extension.dart        # ThemeData extensions
    naming/color_namer.dart                     # Human-readable color names
    palette/accessible_palette.dart             # Distinguishable palette gen
    palette/accessible_swatch.dart              # MaterialColor swatch gen
    platform/platform_accessibility.dart        # OS accessibility detection
    scope/daltonism_scope.dart                  # InheritedWidget scope
    storage/in_memory_storage.dart              # In-memory storage impl
    substitution/color_substitution.dart        # Safe color replacements
    utils/accessible_foreground.dart            # Foreground color picker
    utils/color_distance.dart                   # Perceptual distance metrics
    utils/color_parsing.dart                    # Hex/RGB/HSL parsing
    validator/color_pair_validator.dart          # Confusability checker
    widgets/daltonism_animated_filter.dart       # Animated filter widget
    widgets/daltonism_debug_overlay.dart         # Developer overlay
    widgets/daltonism_image_filter.dart          # Image correction widget
    widgets/daltonism_simulator.dart             # Simulation preview widget
    widgets/daltonism_theme_builder.dart         # Reactive theme widget
```

## Running Tests

```sh
dart pub global activate very_good_cli
very_good test --coverage
```

## License

MIT

[license_badge]: https://img.shields.io/badge/license-MIT-blue.svg
[license_link]: https://opensource.org/licenses/MIT
[very_good_analysis_badge]: https://img.shields.io/badge/style-very_good_analysis-B22C89.svg
[very_good_analysis_link]: https://pub.dev/packages/very_good_analysis
