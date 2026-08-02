import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/widgets/daltonism_simulator.dart';
import 'package:flutter/material.dart';

/// A developer overlay that displays the current daltonism mode and
/// allows cycling through deficiency types for testing.
///
/// Wraps the child in a [Stack] with a floating control panel and applies
/// the selected simulation to the entire subtree.
///
/// ```dart
/// DaltonismDebugOverlay(
///   enabled: kDebugMode,
///   child: MyApp(),
/// )
/// ```
class DaltonismDebugOverlay extends StatefulWidget {
  const DaltonismDebugOverlay({
    required this.child,
    this.enabled = true,
    this.initialType = DaltonismEnum.none,
    this.initialSeverity = Severity.complete,
    this.position = DaltonismOverlayPosition.bottomRight,
    super.key,
  });

  /// The app subtree to wrap.
  final Widget child;

  /// Whether the overlay is active.
  final bool enabled;

  /// Starting deficiency type.
  final DaltonismEnum initialType;

  /// Starting severity.
  final Severity initialSeverity;

  /// Where to place the overlay controls.
  final DaltonismOverlayPosition position;

  @override
  State<DaltonismDebugOverlay> createState() =>
      _DaltonismDebugOverlayState();
}

class _DaltonismDebugOverlayState extends State<DaltonismDebugOverlay> {
  late DaltonismEnum _type;
  late Severity _severity;
  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    _type = widget.initialType;
    _severity = widget.initialSeverity;
  }

  void _next() {
    const values = DaltonismEnum.values;
    final nextIndex = (values.indexOf(_type) + 1) % values.length;
    setState(() => _type = values[nextIndex]);
  }

  void _previous() {
    const values = DaltonismEnum.values;
    final prevIndex =
        (values.indexOf(_type) - 1 + values.length) % values.length;
    setState(() => _type = values[prevIndex]);
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          DaltonismSimulator(
            type: _type,
            severity: _severity,
            child: widget.child,
          ),
          Positioned(
            right: widget.position == DaltonismOverlayPosition.bottomRight
                ? 16
                : null,
            left: widget.position == DaltonismOverlayPosition.bottomLeft
                ? 16
                : null,
            bottom: 16,
            child: _buildPanel(),
          ),
        ],
      ),
    );
  }

  Widget _buildPanel() {
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(12),
      color: const Color(0xF0222222),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Compact header
            GestureDetector(
              onTap: () => setState(() => _expanded = !_expanded),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.visibility,
                    color: Color(0xFFFFFFFF),
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _type.displayName,
                    style: const TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontSize: 11,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    _expanded
                        ? Icons.expand_less
                        : Icons.expand_more,
                    color: const Color(0xFFFFFFFF),
                    size: 16,
                  ),
                ],
              ),
            ),
            if (_expanded) ...[
              const SizedBox(height: 8),
              // Navigation buttons
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _OverlayButton(
                    icon: Icons.chevron_left,
                    onTap: _previous,
                  ),
                  const SizedBox(width: 4),
                  _OverlayButton(
                    icon: Icons.chevron_right,
                    onTap: _next,
                  ),
                  const SizedBox(width: 8),
                  _OverlayButton(
                    icon: Icons.refresh,
                    onTap: () => setState(
                      () => _type = DaltonismEnum.none,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Severity selector
              Row(
                mainAxisSize: MainAxisSize.min,
                children: Severity.values.map((s) {
                  final isSelected = s == _severity;
                  return GestureDetector(
                    onTap: () => setState(() => _severity = s),
                    child: Container(
                      margin: const EdgeInsets.only(right: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF4CAF50)
                            : const Color(0xFF444444),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        s.name[0].toUpperCase(),
                        style: const TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontSize: 10,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _OverlayButton extends StatelessWidget {
  const _OverlayButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFF444444),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(icon, color: const Color(0xFFFFFFFF), size: 16),
      ),
    );
  }
}

/// Position of the debug overlay controls.
enum DaltonismOverlayPosition {
  bottomLeft,
  bottomRight,
}
