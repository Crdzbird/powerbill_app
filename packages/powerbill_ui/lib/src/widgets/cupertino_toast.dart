import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:powerbill_ui/src/glass/glass.dart';
import 'package:powerbill_ui/src/tokens/powerbill_radius.dart';
import 'package:powerbill_ui/src/tokens/powerbill_spacing.dart';

/// The transient message iOS never gave us a widget for.
///
/// A capsule that rises from the bottom, holds, and fades. Not a snack bar
/// with rounded corners: no action slot and no dismiss affordance, because the
/// iOS convention for "that happened" is something you read and ignore, and
/// anything needing an answer is an alert or an action sheet.
///
/// Shown through an overlay rather than a messenger, so the caller must have
/// captured the glass decision. `PlatformSnackBar` does that.
class CupertinoToast extends StatefulWidget {
  const CupertinoToast({
    required this.content,
    required this.glass,
    required this.duration,
    required this.onDone,
    super.key,
  });

  /// What it says.
  final Widget content;

  /// Whether the chrome material was resolved on at the call site.
  final bool glass;

  /// How long it stays once it has arrived.
  final Duration duration;

  /// Called once it has left, so the entry can go.
  final VoidCallback onDone;

  @override
  State<CupertinoToast> createState() => _CupertinoToastState();
}

class _CupertinoToastState extends State<CupertinoToast>
    with SingleTickerProviderStateMixin {
  late final _in = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
  );

  @override
  void initState() {
    super.initState();
    unawaited(_run());
  }

  /// In, hold, out, gone.
  Future<void> _run() async {
    await _in.forward();
    await Future<void>.delayed(widget.duration);
    if (!mounted) return;
    await _in.reverse();
    widget.onDone();
  }

  @override
  void dispose() {
    _in.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curve = CurvedAnimation(parent: _in, curve: Curves.easeOutCubic);
    final slide = Tween(begin: const Offset(0, .4), end: Offset.zero);
    return Positioned(
      left: PowerbillSpacing.space4,
      right: PowerbillSpacing.space4,
      // Clear of the home indicator and of a tab bar if there is one.
      bottom: MediaQuery.paddingOf(context).bottom + PowerbillSpacing.space6,
      child: FadeTransition(
        opacity: curve,
        child: SlideTransition(
          position: slide.animate(curve),
          child: Glass(
            glass: widget.glass,
            radius: PowerbillRadius.full,
            padding: const EdgeInsets.symmetric(
              horizontal: PowerbillSpacing.space5,
              vertical: PowerbillSpacing.space3,
            ),
            child: DefaultTextStyle(
              textAlign: TextAlign.center,
              style: CupertinoTheme.of(context).textTheme.textStyle,
              child: widget.content,
            ),
          ),
        ),
      ),
    );
  }
}
