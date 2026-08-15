import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/adaptive/powerbill_context.dart';

class PlatformTextButton extends StatelessWidget {
  const PlatformTextButton({
    required this.child,
    super.key,
    this.icon,
    this.onPressed,
    this.onLongPress,
    this.onlyMaterial = false,
    this.onlyCupertino = false,

    /// Material
    this.materialAutofocus = false,
    this.materialButtonStyle,
    this.materialClipBehavior = Clip.none,
    this.materialFocusNode,
    this.materialOnFocusChange,
    this.materialOnHover,
    this.materialPadding,
    this.widgetStatesController,

    /// Cupertino
    this.cupertinoThemeData,
    this.cupertinoPadding,
    this.cupertinoMinSize,
    this.cupertinoDisabledColor,
    this.cupertinoAlignment = Alignment.center,
    this.cupertinoPressedOpacity = 0.4,
    this.materialOverlayColor,
  });
  const PlatformTextButton.icon({
    required this.child,
    required this.icon,
    super.key,
    this.onPressed,
    this.onLongPress,
    this.onlyMaterial = false,
    this.onlyCupertino = false,

    // Material
    this.materialAutofocus = false,
    this.materialButtonStyle,
    this.materialClipBehavior = Clip.none,
    this.materialFocusNode,
    this.materialOnFocusChange,
    this.materialOnHover,
    this.materialOverlayColor,
    this.materialPadding,
    this.widgetStatesController,

    // Cupertino
    this.cupertinoAlignment = Alignment.center,
    this.cupertinoDisabledColor,
    this.cupertinoMinSize,
    this.cupertinoPadding,
    this.cupertinoPressedOpacity = 0.4,
    this.cupertinoThemeData,
  });

  // Common
  final Widget child;
  final Widget? icon;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;

  /// Show ElevateButton
  final bool onlyMaterial;

  /// Show CupertinoButton
  final bool onlyCupertino;

  // Material
  final bool materialAutofocus;
  final ButtonStyle? materialButtonStyle;
  final Clip materialClipBehavior;
  final FocusNode? materialFocusNode;
  final ValueChanged<bool>? materialOnFocusChange;
  final ValueChanged<bool>? materialOnHover;
  final Color? materialOverlayColor;
  final EdgeInsetsGeometry? materialPadding;
  final WidgetStatesController? widgetStatesController;

  // Cupertino
  final AlignmentGeometry cupertinoAlignment;
  final Color? cupertinoDisabledColor;
  final double? cupertinoMinSize;
  final EdgeInsetsGeometry? cupertinoPadding;
  final double cupertinoPressedOpacity;
  final CupertinoThemeData? cupertinoThemeData;
  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      if (onlyCupertino) return _buildCupertino();
      return _buildMaterial();
    }
    if ((context.isApple || onlyCupertino) && !onlyMaterial) {
      return _buildCupertino();
    }
    return _buildMaterial();
  }

  _CupertinoTextButton _buildCupertino() {
    return _CupertinoTextButton(
      onLongPress: onLongPress,
      cupertinoThemeData: cupertinoThemeData,
      onPressed: onPressed,
      cupertinoPadding: cupertinoPadding,
      cupertinoMinSize: cupertinoMinSize,
      cupertinoAlignment: cupertinoAlignment,
      cupertinoPressedOpacity: cupertinoPressedOpacity,
      cupertinoDisabledColor: cupertinoDisabledColor,
      icon: icon,
      child: child,
    );
  }

  TextButton _buildMaterial() {
    final defaultStyle = ButtonStyle(
      padding: materialPadding != null
          ? WidgetStateProperty.all(materialPadding)
          : null,
      overlayColor: materialOverlayColor != null
          ? WidgetStatePropertyAll(materialOverlayColor!.withAlpha(0x1F))
          : null,
    );
    if (icon != null) {
      return TextButton.icon(
        onPressed: onPressed,
        icon: icon,
        autofocus: materialAutofocus,
        clipBehavior: materialClipBehavior,
        focusNode: materialFocusNode,
        onFocusChange: materialOnFocusChange,
        onHover: materialOnHover,
        onLongPress: onLongPress,
        statesController: widgetStatesController,
        style: materialButtonStyle ?? defaultStyle,
        label: child,
      );
    }
    return TextButton(
      onPressed: onPressed,
      autofocus: materialAutofocus,
      clipBehavior: materialClipBehavior,
      focusNode: materialFocusNode,
      onFocusChange: materialOnFocusChange,
      onHover: materialOnHover,
      onLongPress: onLongPress,
      statesController: widgetStatesController,
      style: materialButtonStyle ?? defaultStyle,
      child: child,
    );
  }
}

class _CupertinoTextButton extends StatelessWidget {
  const _CupertinoTextButton({
    required this.onLongPress,
    required this.cupertinoThemeData,
    required this.onPressed,
    required this.cupertinoPadding,
    required this.cupertinoMinSize,
    required this.cupertinoAlignment,
    required this.cupertinoPressedOpacity,
    required this.cupertinoDisabledColor,
    required this.icon,
    required this.child,
  });

  final VoidCallback? onLongPress;
  final CupertinoThemeData? cupertinoThemeData;
  final VoidCallback? onPressed;
  final EdgeInsetsGeometry? cupertinoPadding;
  final double? cupertinoMinSize;
  final AlignmentGeometry cupertinoAlignment;
  final double cupertinoPressedOpacity;
  final Color? cupertinoDisabledColor;
  final Widget? icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onLongPress: onLongPress,
      child: CupertinoTheme(
        data: cupertinoThemeData ?? CupertinoTheme.of(context),
        child: CupertinoButton(
          onPressed: onPressed,
          padding: cupertinoPadding,
          alignment: cupertinoAlignment,
          pressedOpacity: cupertinoPressedOpacity,
          disabledColor:
              cupertinoDisabledColor ?? CupertinoColors.quaternarySystemFill,
          child: icon != null
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: icon,
                    ),
                    child,
                  ],
                )
              : child,
        ),
      ),
    );
  }
}
