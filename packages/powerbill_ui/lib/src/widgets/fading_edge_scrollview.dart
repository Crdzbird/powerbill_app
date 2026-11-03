import 'package:material_ui/material_ui.dart';

/// Flutter widget for displaying fading edge at start/end of scroll views
class FadingEdgeScrollView extends StatefulWidget {
  const FadingEdgeScrollView._internal({
    required this.child,
    required this.scrollController,
    required this.reverse,
    required this.scrollDirection,
    required this.gradientFractionOnStart,
    required this.gradientFractionOnEnd,
    super.key,
  }) : assert(
         gradientFractionOnStart >= 0 && gradientFractionOnStart <= 1,
         ' gradientFractionOnStart must be between 0 and 1',
       ),
       assert(
         gradientFractionOnEnd >= 0 && gradientFractionOnEnd <= 1,
         ' gradientFractionOnEnd must be between 0 and 1',
       );

  /// With a [ScrollView], which must have its controller set.
  factory FadingEdgeScrollView.fromScrollView({
    required ScrollView child,
    Key? key,
    double gradientFractionOnStart = 0.1,
    double gradientFractionOnEnd = 0.1,
  }) {
    final controller = child.controller;
    if (controller == null) {
      throw Exception('Child must have controller set');
    }

    return FadingEdgeScrollView._internal(
      key: key,
      scrollController: controller,
      scrollDirection: child.scrollDirection,
      reverse: child.reverse,
      gradientFractionOnStart: gradientFractionOnStart,
      gradientFractionOnEnd: gradientFractionOnEnd,
      child: child,
    );
  }

  /// With a [SingleChildScrollView], which must have its controller set.
  factory FadingEdgeScrollView.fromSingleChildScrollView({
    required SingleChildScrollView child,
    Key? key,
    double gradientFractionOnStart = 0.1,
    double gradientFractionOnEnd = 0.1,
  }) {
    final controller = child.controller;
    if (controller == null) {
      throw Exception('Child must have controller set');
    }

    return FadingEdgeScrollView._internal(
      key: key,
      scrollController: controller,
      scrollDirection: child.scrollDirection,
      reverse: child.reverse,
      gradientFractionOnStart: gradientFractionOnStart,
      gradientFractionOnEnd: gradientFractionOnEnd,
      child: child,
    );
  }

  /// With a [PageView], which must have its controller set.
  factory FadingEdgeScrollView.fromPageView({
    required PageView child,
    Key? key,
    double gradientFractionOnStart = 0.1,
    double gradientFractionOnEnd = 0.1,
  }) {
    final controller = child.controller;
    if (controller == null) {
      throw Exception('Child must have controller set');
    }

    return FadingEdgeScrollView._internal(
      key: key,
      scrollController: controller,
      scrollDirection: child.scrollDirection,
      reverse: child.reverse,
      gradientFractionOnStart: gradientFractionOnStart,
      gradientFractionOnEnd: gradientFractionOnEnd,
      child: child,
    );
  }

  /// Constructor for [FadingEdgeScrollView] with [AnimatedList] as child
  /// child must have [AnimatedList.controller] set
  factory FadingEdgeScrollView.fromAnimatedList({
    required AnimatedList child,
    Key? key,
    double gradientFractionOnStart = 0.1,
    double gradientFractionOnEnd = 0.1,
  }) {
    final controller = child.controller;
    if (controller == null) {
      throw Exception('Child must have controller set');
    }

    return FadingEdgeScrollView._internal(
      key: key,
      scrollController: controller,
      scrollDirection: child.scrollDirection,
      reverse: child.reverse,
      gradientFractionOnStart: gradientFractionOnStart,
      gradientFractionOnEnd: gradientFractionOnEnd,
      child: child,
    );
  }

  /// With a [ListWheelScrollView], which must have its controller set.
  factory FadingEdgeScrollView.fromListWheelScrollView({
    required ListWheelScrollView child,
    Key? key,
    double gradientFractionOnStart = 0.1,
    double gradientFractionOnEnd = 0.1,
  }) {
    final controller = child.controller;
    if (controller == null) {
      throw Exception('Child must have controller set');
    }

    return FadingEdgeScrollView._internal(
      key: key,
      scrollController: controller,
      scrollDirection: Axis.vertical,
      reverse: false,
      gradientFractionOnStart: gradientFractionOnStart,
      gradientFractionOnEnd: gradientFractionOnEnd,
      child: child,
    );
  }

  /// child widget
  final Widget child;

  /// The child's scroll controller. See [ScrollView.controller].
  final ScrollController scrollController;

  /// Whether the child scrolls in the reading direction.
  final bool reverse;

  /// The axis the child scrolls along.
  final Axis scrollDirection;

  /// How much of the leading half the fade covers, 0 to 1. Zero is no fade,
  /// one covers that half entirely.
  final double gradientFractionOnStart;

  /// The same for the trailing half.
  final double gradientFractionOnEnd;

  @override
  FadingEdgeScrollViewState createState() => FadingEdgeScrollViewState();
}

class FadingEdgeScrollViewState extends State<FadingEdgeScrollView>
    with WidgetsBindingObserver {
  late ScrollController _controller;
  _ScrollState _scrollState = _ScrollState.notScrollable;

  /// Whether the trailing edge currently fades, for a test to assert. A
  /// shader mask leaves nothing in the tree to look for, so without this the
  /// only check available is that it did not throw, which is how the fade
  /// came to be missing at rest for as long as it was.
  ///
  /// It was missing because the state starts at `notScrollable`, which draws
  /// no gradient, and every path that recomputes it needs a position with
  /// dimensions. The first frame has none, so the early return fired and
  /// nothing asked again: an overflowing row sat hard-clipped until it was
  /// scrolled, which is the one moment the fade was there to invite. The
  /// post-frame callback in `initState` is what asks again.
  bool get fadesAtEnd => _scrollState.isShowGradientAtEnd;

  @override
  void initState() {
    super.initState();
    _controller = widget.scrollController;
    _controller.addListener(_updateScrollState);

    WidgetsBinding.instance.addPostFrameCallback((_) => _updateScrollState());

    WidgetsBinding.instance.addObserver(this);
  }

  bool get _controllerIsReady =>
      _controller.hasClients && _controller.positions.last.hasContentDimensions;

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
    _controller.removeListener(_updateScrollState);
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    _updateScrollState();
  }

  @override
  Widget build(BuildContext context) => ShaderMask(
    shaderCallback: (bounds) => _createShaderGradient().createShader(
      bounds.shift(Offset(-bounds.left, -bounds.top)),
      textDirection: Directionality.of(context),
    ),
    blendMode: BlendMode.dstIn,
    child: NotificationListener<ScrollMetricsNotification>(
      child: widget.child,
      onNotification: (_) {
        _updateScrollState();
        return false;
      },
    ),
  );

  Gradient _createShaderGradient() => LinearGradient(
    begin: _gradientStart,
    end: _gradientEnd,
    stops: [
      0,
      widget.gradientFractionOnStart * 0.5,
      1 - widget.gradientFractionOnEnd * 0.5,
      1,
    ],
    colors: _getColors(
      widget.gradientFractionOnStart > 0 && _scrollState.isShowGradientAtStart,
      widget.gradientFractionOnEnd > 0 && _scrollState.isShowGradientAtEnd,
    ),
  );

  AlignmentGeometry get _gradientStart =>
      widget.scrollDirection == Axis.vertical
      ? _verticalStart
      : _horizontalStart;

  AlignmentGeometry get _gradientEnd =>
      widget.scrollDirection == Axis.vertical ? _verticalEnd : _horizontalEnd;

  Alignment get _verticalStart =>
      widget.reverse ? Alignment.bottomCenter : Alignment.topCenter;

  Alignment get _verticalEnd =>
      widget.reverse ? Alignment.topCenter : Alignment.bottomCenter;

  AlignmentDirectional get _horizontalStart => widget.reverse
      ? AlignmentDirectional.centerEnd
      : AlignmentDirectional.centerStart;

  AlignmentDirectional get _horizontalEnd => widget.reverse
      ? AlignmentDirectional.centerStart
      : AlignmentDirectional.centerEnd;

  List<Color> _getColors(bool showGradientAtStart, bool showGradientAtEnd) => [
    if (showGradientAtStart) Colors.transparent else Colors.white,
    Colors.white,
    Colors.white,
    if (showGradientAtEnd) Colors.transparent else Colors.white,
  ];

  void _updateScrollState() {
    if (!mounted || !_controllerIsReady) {
      return;
    }

    final offset = _controller.positions.last.pixels;
    final minOffset = _controller.positions.last.minScrollExtent;
    final maxOffset = _controller.positions.last.maxScrollExtent;

    final isScrolledToEnd = offset >= maxOffset;
    final isScrolledToStart = offset <= minOffset;

    final scrollState = switch ((isScrolledToStart, isScrolledToEnd)) {
      (true, true) => _ScrollState.notScrollable,
      (true, false) => _ScrollState.scrollableAtStart,
      (false, true) => _ScrollState.scrollableAtEnd,
      (false, false) => _ScrollState.scrollableInTheMiddle,
    };

    if (_scrollState != scrollState) {
      setState(() {
        _scrollState = scrollState;
      });
    }
  }
}

enum _ScrollState {
  notScrollable,
  scrollableAtStart,
  scrollableAtEnd,
  scrollableInTheMiddle;

  bool get isShowGradientAtStart =>
      this == _ScrollState.scrollableAtEnd ||
      this == _ScrollState.scrollableInTheMiddle;

  bool get isShowGradientAtEnd =>
      this == _ScrollState.scrollableAtStart ||
      this == _ScrollState.scrollableInTheMiddle;
}
