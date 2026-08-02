import 'dart:async';

import 'package:app/presentation/widgets/fading_edge_scrollview.dart';
import 'package:flutter/material.dart';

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
  /// and scrolls back up when it reaches the end.
  /// Optionally accepts a [MarqueeTextController] to control scroll behavior.
  ///
  /// Example:
  /// ```dart
  /// MarqueeText(
  ///   scrollDirection: Axis.horizontal,
  ///   speed: 20,
  ///   startPauseDuration: const Duration(milliseconds: 500),
  ///   endPauseDuration: const Duration(seconds: 2),
  ///   child: Text("Very long paragraph of text...")
  /// );
  /// ```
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

  /// Controls the state of scrolling. If not provided, uses its default
  /// internal controller with `autoStart` enabled.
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

  double get maxScrollExtent =>
      _scrollController.hasClients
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

    // Listen for scroll controller updates to check if scrolling is needed
    _scrollController.addListener(_checkIfNeedsScrolling);

    // Listen for marquee controller changes
    _marqueeController.addListener(_handleMarqueeControllerChanged);

    // Check if we should start scrolling after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkIfNeedsScrolling();
      _handleMarqueeControllerChanged();
    });
  }

  @override
  void dispose() {
    // Before the controller goes, so a pause in flight cannot wake up and
    // animate a disposed ScrollController.
    _cancelPause();
    _scrollController.removeListener(_checkIfNeedsScrolling);
    _marqueeController.removeListener(_handleMarqueeControllerChanged);
    _scrollController.dispose();

    // Only dispose the controller if it was created internally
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
  /// `Future.delayed` cannot be cancelled. A marquee disposed mid-pause left a
  /// timer pending for up to [MarqueeText.startPauseDuration] — ten seconds by
  /// default — which then resumed the loop against an already-disposed
  /// ScrollController.
  ///
  /// It only bites when the marquee is actually running, which is to say when
  /// the text does not fit: long strings, and any large accessibility font
  /// scale.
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

  /// Check if the content needs scrolling
  void _checkIfNeedsScrolling() {
    if (!_scrollController.hasClients) return;

    final shouldScroll = maxScrollExtent > 0;

    if (shouldScroll != _needsScrolling) {
      setState(() {
        _needsScrolling = shouldScroll;
      });

      // If no scrolling is needed, reset to beginning
      if (!shouldScroll && _scrollController.offset > 0) {
        _scrollController.jumpTo(0);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Deliberately NOT wrapped in a LayoutBuilder.
    //
    // This used to be one, purely to re-run the check below on every layout —
    // its `constraints` were never read. LayoutBuilder refuses to report
    // intrinsic dimensions, and because a MarqueeText wraps every price on the
    // dashboard, that made the whole screen unmeasurable: a parent that sizes
    // by intrinsic height (SliverFillRemaining, IntrinsicHeight) crashed with
    // `Null check operator used on a null value` in the viewport.
    //
    // Without it, intrinsics pass straight through — SingleChildScrollView and
    // ShaderMask both delegate to the child — so the text can grow with the
    // user's font scale and its ancestors can measure it and scroll.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkIfNeedsScrolling();
    });

    final scrollView = SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      scrollDirection: widget.scrollDirection,
      controller: _scrollController,
      child: widget.child,
    );

    // Only apply fading edge if scrolling is actually needed
    return _needsScrolling
        ? FadingEdgeScrollView.fromSingleChildScrollView(child: scrollView)
        : scrollView;
  }

  Future<void> _scroll() async {
    // If scrolling has stopped but we're not at the beginning, jump to start
    if (_scrollController.hasClients &&
        _scrollController.offset > 0 &&
        !_marqueeController.started) {
      _scrollController.jumpTo(0);
      return;
    }

    // Main scrolling loop
    while (_isScrollingAllowed()) {
      // Step 1: Initial pause before scrolling begins
      await _pause(widget.startPauseDuration);
      if (!_canContinueScrolling(requiredOffset: 0)) break;

      // Step 2: Scroll to the end
      await _scrollController.animateTo(
        maxScrollExtent,
        duration: scrollDuration,
        curve: widget.primaryCurve,
      );
      if (!_canContinueScrolling(requiredOffset: maxScrollExtent)) break;

      // Step 3: Pause at the end
      await _pause(widget.endPauseDuration ?? widget.startPauseDuration);
      if (!_canContinueScrolling(requiredOffset: maxScrollExtent)) break;

      // Step 4: Scroll back to the beginning
      await _scrollController.animateTo(
        0,
        duration: widget.returnDuration,
        curve: widget.returnCurve,
      );
    }
  }

  /// Check if scrolling is allowed based on controller state and need
  bool _isScrollingAllowed() {
    // `mounted` first: after dispose, touching the ScrollController throws.
    return mounted &&
        _scrollController.hasClients &&
        _marqueeController.started &&
        _needsScrolling;
  }

  /// Check if scrolling can continue based on current state and the
  /// expected scroll offset
  bool _canContinueScrolling({double? requiredOffset}) {
    return _isScrollingAllowed() &&
        (requiredOffset == null ||
            !_scrollController.hasClients ||
            _scrollController.offset == requiredOffset);
  }
}
