import 'package:app/models/extensions/build_context_extension.dart';
import 'package:flutter/widgets.dart';
import 'package:shimmer/shimmer.dart';

/// How far a still placeholder is faded. Enough to read as unfinished, not so
/// far that the shape it is holding stops being visible.
const double _placeholderOpacity = 0.4;

extension WidgetExtension on Widget {
  /// This, marked as content that has not arrived yet.
  ///
  /// A sweep by default, and under `Reduce Motion` a dim instead. Four
  /// screens hold a full-page skeleton while they load, so the sweep is the
  /// largest movement in the app and the clearest case the setting exists
  /// for. Dimming rather than simply stopping, because some of these
  /// placeholders are real text at a placeholder value: a still, full-strength
  /// `0.00000` reads as a price rather than as a gap.
  Widget shimmer(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return Opacity(opacity: _placeholderOpacity, child: this);
    }
    return Shimmer.fromColors(
      baseColor: context.theme.colorScheme.primary,
      highlightColor: context.theme.colorScheme.secondary.withValues(
        alpha: 0.2,
      ),
      child: this,
    );
  }

  ShaderMask gradient({
    required Gradient gradient,
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
  }) => ShaderMask(
    blendMode: BlendMode.srcATop,
    shaderCallback: (rect) {
      final beginOffset = (begin is Alignment)
          ? begin.alongSize(rect.size)
          : (begin as AlignmentDirectional)
                .resolve(TextDirection.ltr)
                .alongSize(rect.size);

      final endOffset = (end is Alignment)
          ? end.alongSize(rect.size)
          : (end as AlignmentDirectional)
                .resolve(TextDirection.ltr)
                .alongSize(rect.size);

      return gradient.createShader(Rect.fromPoints(beginOffset, endOffset));
    },
    child: this,
  );
}
