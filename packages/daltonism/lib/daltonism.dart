/// Daltonism — color vision deficiency simulation, correction, and theming.
library;

// Adaptive
export 'src/adaptive/adaptive_color_scheme.dart';

// Color transform
export 'src/color_transform/color_matrix.dart';
export 'src/color_transform/color_transform.dart';

// Contrast
export 'src/contrast/wcag_contrast.dart';

// Datasource
export 'src/daltonism/daltonism_datasource.dart';

// Detection
export 'src/detection/color_blindness_test.dart';

// Enums
export 'src/enum/daltonism_enum.dart';
export 'src/enum/severity_enum.dart';

// Export
export 'src/export/palette_exporter.dart';

// Extensions
export 'src/extensions/color_extension.dart';
export 'src/extensions/color_list_extension.dart';
export 'src/extensions/color_scheme_extension.dart';
export 'src/extensions/theme_data_extension.dart';

// Naming
export 'src/naming/color_namer.dart';

// Palette
export 'src/palette/accessible_palette.dart';
export 'src/palette/accessible_swatch.dart';

// Platform
export 'src/platform/platform_accessibility.dart';

// Scope
export 'src/scope/daltonism_scope.dart';

// Storage
export 'src/storage/in_memory_storage.dart';

// Substitution
export 'src/substitution/color_substitution.dart';

// Utils
export 'src/utils/accessible_foreground.dart';
export 'src/utils/color_distance.dart';
export 'src/utils/color_parsing.dart';

// Validator
export 'src/validator/color_pair_validator.dart';

// Widgets
export 'src/widgets/daltonism_animated_filter.dart';
export 'src/widgets/daltonism_debug_overlay.dart';
export 'src/widgets/daltonism_image_filter.dart';
export 'src/widgets/daltonism_matrix_fallback.dart';
export 'src/widgets/daltonism_shader.dart';
export 'src/widgets/daltonism_simulator.dart';
export 'src/widgets/daltonism_theme_builder.dart';
