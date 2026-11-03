import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/widgets/fading_edge_scrollview.dart';

class MarqueeTextController extends ChangeNotifier {
  MarqueeTextController({bool autoStart = false}) : _started = autoStart;
  bool _started;

  /// Check if scrolling has started
  bool get started => _started;

  void startScroll() {
    _started = true;
    notifyListeners();
  }

  void stopScroll() {
    _started = false;
    notifyListeners();
  }
}

class MarqueeText extends StatefulWidget {
  /// Creates a widget that scrolls to reveal child contents if it overflows,
  /// and scrolls back up when it reaches the end. Optionally accepts a
  /// [MarqueeTextController] to control scroll behaviour.
  ///
  /// Under `Reduce Motion` it never scrolls. The text stays where it starts
  /// and the fading edge says there is more of it, which is the whole of what
  /// the movement was telling anyone.
  ///
  /// Deliberately not wrapped in a `LayoutBuilder`. It used to be, purely to
  /// re-run the overflow check on every layout, and its constraints were
  /// never read. `LayoutBuilder` refuses to report intrinsic dimensions, and
  /// because a marquee wrapped every price on the dashboard that made the
  /// whole screen unmeasurable: a parent sizing by intrinsic height crashed
  /// with `Null check operator used on a null value` in the viewport. Without
  /// it, intrinsics pass straight through, so the text can grow with the font
  /// scale and its ancestors can measure it.
  const MarqueeText({
    required this.child,
    super.key,
    this.scrollDirection = Axis.horizontal,
    this.returnDuration = const Duration(milliseconds: 800),
    this.startPauseDuration = const Duration(seconds: 10),
    this.endPauseDuration,
    this.speed = 20,
    this.controller,
    this.primaryCurve = Curves.linear,
    this.returnCurve = Curves.easeOut,
  }) : assert(speed > 0, 'Speed has to be greater than zero');
  final Widget child;
  final Axis scrollDirection;

  /// Speed at which the widget scrolls in pixels per second.
  /// Has to be greater than zero.
  final int speed;

  /// How long it takes for the widget to scroll back up from the end.
  final Duration returnDuration;

  /// How long it takes for widget to begin scrolling.
  final Duration startPauseDuration;

  /// How long the scrolling pauses at the end before scrolling back up.
  /// If null, it is the same as [startPauseDuration].
  final Duration? endPauseDuration;

  /// Controls scrolling. Without one, an internal `autoStart` controller.
  final MarqueeTextController? controller;

  final Curve primaryCurve;

  final Curve returnCurve;

  @override
  State<MarqueeText> createState() => _MarqueeTextState();
}

class _MarqueeTextState extends State<MarqueeText> {
  late final ScrollController _scrollController;
  late final MarqueeTextController _marqueeController;
  bool _needsScrolling = false;
  Timer? _pauseTimer;
  Completer<void>? _pauseCompleter;

  double get maxScrollExtent => _scrollController.hasClients
      ? _scrollController.position.maxScrollExtent
      : 0;

  Duration get scrollDuration =>
      Duration(milliseconds: ((maxScrollExtent / widget.speed) * 1000).toInt());

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _marqueeController =
        widget.controller ?? MarqueeTextController(autoStart: true);

    _scrollController.addListener(_checkIfNeedsScrolling);

    _marqueeController.addListener(_handleMarqueeControllerChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkIfNeedsScrolling();
      _handleMarqueeControllerChanged();
    });
  }

  @override
  void dispose() {
    _cancelPause();
    _scrollController.removeListener(_checkIfNeedsScrolling);
    _marqueeController.removeListener(_handleMarqueeControllerChanged);
    _scrollController.dispose();

    if (widget.controller == null) {
      _marqueeController.dispose();
    }

    super.dispose();
  }

  /// Handle changes in the marquee controller
  void _handleMarqueeControllerChanged() {
    if (_marqueeController.started && _needsScrolling) {
      unawaited(_scroll());
    }
  }

  /// A pause that is cut short when the widget goes away.
  ///
  /// `Future.delayed` cannot be cancelled. A marquee disposed mid-pause left
  /// a timer pending for up to [MarqueeText.startPauseDuration], ten seconds
  /// by default, which then resumed the loop against an already-disposed
  /// ScrollController. It only bites while the marquee is running, which is
  /// to say when the text does not fit: long strings, and any large
  /// accessibility font scale.
  Future<void> _pause(Duration duration) {
    _cancelPause();
    final completer = Completer<void>();
    _pauseCompleter = completer;
    _pauseTimer = Timer(duration, () {
      if (!completer.isCompleted) completer.complete();
    });
    return completer.future;
  }

  /// Cancels any pause in flight, completing its future so the loop resumes
  /// and exits through its own guards rather than hanging.
  void _cancelPause() {
    _pauseTimer?.cancel();
    _pauseTimer = null;
    final completer = _pauseCompleter;
    _pauseCompleter = null;
    if (completer != null && !completer.isCompleted) completer.complete();
  }

  /// Whether the reader has asked for movement at all.
  bool _motionAllowed = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _motionAllowed = !MediaQuery.disableAnimationsOf(context);
  }

  /// Check if the content needs scrolling
  void _checkIfNeedsScrolling() {
    if (!_scrollController.hasClients) return;

    final shouldScroll = maxScrollExtent > 0;

    if (shouldScroll != _needsScrolling) {
      setState(() {
        _needsScrolling = shouldScroll;
      });

      if (!shouldScroll && _scrollController.offset > 0) {
        _scrollController.jumpTo(0);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkIfNeedsScrolling();
    });

    final scrollView = SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      scrollDirection: widget.scrollDirection,
      controller: _scrollController,
      child: widget.child,
    );

    return _needsScrolling
        ? FadingEdgeScrollView.fromSingleChildScrollView(child: scrollView)
        : scrollView;
  }

  Future<void> _scroll() async {
    if (_scrollController.hasClients &&
        _scrollController.offset > 0 &&
        !_marqueeController.started) {
      _scrollController.jumpTo(0);
      return;
    }

    while (_isScrollingAllowed()) {
      await _pause(widget.startPauseDuration);
      if (!_canContinueScrolling(requiredOffset: 0)) break;

      await _scrollController.animateTo(
        maxScrollExtent,
        duration: scrollDuration,
        curve: widget.primaryCurve,
      );
      if (!_canContinueScrolling(requiredOffset: maxScrollExtent)) break;

      await _pause(widget.endPauseDuration ?? widget.startPauseDuration);
      if (!_canContinueScrolling(requiredOffset: maxScrollExtent)) break;

      await _scrollController.animateTo(
        0,
        duration: widget.returnDuration,
        curve: widget.returnCurve,
      );
    }
  }

  /// Whether scrolling is allowed by the controller, the content and the
  /// reader's own setting. `mounted` first: after dispose, touching the
  /// ScrollController throws.
  bool _isScrollingAllowed() {
    return mounted &&
        _motionAllowed &&
        _scrollController.hasClients &&
        _marqueeController.started &&
        _needsScrolling;
  }

  /// Whether scrolling can continue from [requiredOffset].
  bool _canContinueScrolling({double? requiredOffset}) {
    return _isScrollingAllowed() &&
        (requiredOffset == null ||
            !_scrollController.hasClients ||
            _scrollController.offset == requiredOffset);
  }
}
