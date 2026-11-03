import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:powerbill_ui/src/tokens/powerbill_motion.dart';
import 'package:powerbill_ui/src/tokens/powerbill_spacing.dart';
import 'package:powerbill_ui/src/widgets/toast_capsule.dart';

/// The transient message iOS never gave us a widget for.
///
/// A capsule that rises from the bottom, holds, and fades. Not a snack bar
/// with rounded corners: no action slot and no dismiss affordance, because
/// the iOS convention for "that happened" is something you read and ignore.
/// Shown through an overlay rather than a messenger, so the caller must have
/// captured the glass decision; `PlatformSnackBar` does that.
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
  late final _in = AnimationController(vsync: this);
  bool _started = false;

  /// Whether the reader has asked for less movement.
  bool get _still => MediaQuery.disableAnimationsOf(context);

  /// Starts here rather than in `initState`, which cannot read a MediaQuery:
  /// the duration depends on [_still], and `forward` reads it once, when it
  /// is called.
  ///
  /// Under Reduce Motion the slide is dropped and only the fade is left: the
  /// slide says where the toast came from, and that is exactly the part the
  /// setting asks to leave out. The bottom clears the home indicator and a
  /// tab bar if there is one.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _in.duration = _still
        ? PowerbillMotion.reducedMotionMax
        : PowerbillMotion.base;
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
    final curve = CurvedAnimation(parent: _in, curve: PowerbillMotion.easeSoft);
    final from = _still ? Offset.zero : const Offset(0, .4);
    final slide = Tween(begin: from, end: Offset.zero);
    return Positioned(
      left: PowerbillSpacing.space4,
      right: PowerbillSpacing.space4,
      bottom: MediaQuery.paddingOf(context).bottom + PowerbillSpacing.space6,
      child: FadeTransition(
        opacity: curve,
        child: SlideTransition(
          position: slide.animate(curve),
          child: ToastCapsule(content: widget.content, glass: widget.glass),
        ),
      ),
    );
  }
}
