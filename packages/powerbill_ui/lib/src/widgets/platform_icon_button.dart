import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/adaptive/powerbill_context.dart';

class PlatformIconButton extends StatelessWidget {
  const PlatformIconButton({
    required this._child,
    this._onPressed,
    super.key,
    this._loading = false,
    this._width,
    this._height,
    this._constraints,
    this._enabled = true,
    this._padding,
    this._tooltip,
    double this._elevation = 0,
    this._borderRadius = const BorderRadius.all(Radius.circular(10)),
    this._backgroundColor,
  });
  final Widget _child;
  final double? _width;
  final double? _height;
  final VoidCallback? _onPressed;
  final BoxConstraints? _constraints;
  final bool _enabled;
  final bool _loading;
  final EdgeInsetsGeometry? _padding;
  final String? _tooltip;
  final double? _elevation;
  final BorderRadius _borderRadius;
  final Color? _backgroundColor;

  @override
  Widget build(BuildContext context) {
    if (context.isApple) {
      return SizedBox(
        width: _width,
        height: _height,
        child: CupertinoButton(
          onPressed: (_loading || !_enabled) ? null : _onPressed,
          borderRadius: _borderRadius,
          color: _backgroundColor,
          child: _loading
              ? const CircularProgressIndicator.adaptive()
              : Semantics(button: true, label: _tooltip, child: _child),
        ),
      );
    }
    return IconButton(
      icon: _child,
      onPressed: _loading ? null : _onPressed,
      enableFeedback: !_loading && _enabled,
      padding: _padding ?? EdgeInsets.zero,
      tooltip: _tooltip,
      style: context.theme.iconButtonTheme.style?.copyWith(
        elevation: WidgetStatePropertyAll(_elevation),
        foregroundColor: _backgroundColor != null
            ? WidgetStateProperty.all(_backgroundColor)
            : null,
        fixedSize: _width != null && _height == null
            ? WidgetStateProperty.all(Size.fromWidth(_width))
            : _width == null && _height != null
            ? WidgetStateProperty.all(Size.fromHeight(_height))
            : _width != null && _height != null
            ? WidgetStateProperty.all(Size(_width, _height))
            : null,
        padding: _padding != null
            ? WidgetStateProperty.all(_padding)
            : WidgetStateProperty.all(EdgeInsets.zero),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: _borderRadius),
        ),
      ),
      constraints: _constraints,
    );
  }
}
