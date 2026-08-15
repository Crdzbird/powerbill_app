import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/adaptive/powerbill_context.dart';

/// The line between two rows, at each platform's own weight.
///
/// There is no `CupertinoDivider`. iOS draws separators itself, inside
/// `CupertinoListSection`, and the rule it follows is not Material's: a true
/// hairline of one physical pixel in `CupertinoColors.separator`, rather than
/// Material's logical pixel in `outlineVariant`. On a 3x screen that is a
/// third of the thickness, and a Material divider on iOS reads as a heavy
/// rule drawn by an app that does not know where it is.
///
/// So the thickness is resolved from the device pixel ratio rather than
/// hardcoded, which is what makes it a hairline on every screen instead of on
/// the one it was tuned against.
class PlatformDivider extends StatelessWidget {
  /// Creates a horizontal separator.
  const PlatformDivider({super.key, this.height, this.indent = 0});

  /// Total vertical space, the line included. Null takes each platform's own.
  final double? height;

  /// Leading inset. iOS indents separators to the start of the row's text;
  /// callers that are not drawing a list leave it at zero.
  final double indent;

  @override
  Widget build(BuildContext context) {
    if (!context.isApple) {
      return Divider(height: height, indent: indent, endIndent: indent);
    }
    final hairline = 1 / MediaQuery.devicePixelRatioOf(context);
    return SizedBox(
      height: height ?? hairline,
      child: Center(
        child: Padding(
          padding: EdgeInsetsDirectional.only(start: indent, end: indent),
          child: Container(
            height: hairline,
            color: CupertinoColors.separator.resolveFrom(context),
          ),
        ),
      ),
    );
  }
}
