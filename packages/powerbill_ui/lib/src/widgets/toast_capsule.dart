import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:powerbill_ui/src/glass/glass.dart';
import 'package:powerbill_ui/src/tokens/powerbill_radius.dart';
import 'package:powerbill_ui/src/tokens/powerbill_spacing.dart';

/// The pill a toast says its message inside.
///
/// Its own widget so that `CupertinoToast` is the three things it is actually
/// about: when it arrives, how long it holds, and what it does under Reduce
/// Motion.
final class ToastCapsule extends StatelessWidget {
  const ToastCapsule({required this.content, required this.glass, super.key});

  /// What it says.
  final Widget content;

  /// Whether the chrome material was resolved on at the call site.
  final bool glass;

  @override
  Widget build(BuildContext context) => Glass(
    glass: glass,
    radius: PowerbillRadius.full,
    padding: const EdgeInsets.symmetric(
      horizontal: PowerbillSpacing.space5,
      vertical: PowerbillSpacing.space3,
    ),
    child: DefaultTextStyle(
      textAlign: TextAlign.center,
      style: CupertinoTheme.of(context).textTheme.textStyle,
      child: content,
    ),
  );
}
