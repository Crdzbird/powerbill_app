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
    return LayoutBuilder(
      builder: (context, constraints) {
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
      },
    );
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
      await Future<void>.delayed(widget.startPauseDuration);
      if (!_canContinueScrolling(requiredOffset: 0)) break;

      // Step 2: Scroll to the end
      await _scrollController.animateTo(
        maxScrollExtent,
        duration: scrollDuration,
        curve: widget.primaryCurve,
      );
      if (!_canContinueScrolling(requiredOffset: maxScrollExtent)) break;

      // Step 3: Pause at the end
      await Future<void>.delayed(
        widget.endPauseDuration ?? widget.startPauseDuration,
      );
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
    return _scrollController.hasClients &&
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
