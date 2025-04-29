import 'package:flutter/widgets.dart';
import 'package:power_bill/presentation/extensions/build_context_extension.dart';
import 'package:shimmer/shimmer.dart';

extension WidgetExtension on Widget {
  Widget shimmer(BuildContext context) {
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
      final beginOffset =
          (begin is Alignment)
              ? begin.alongSize(rect.size)
              : (begin as AlignmentDirectional)
                  .resolve(TextDirection.ltr)
                  .alongSize(rect.size);

      final endOffset =
          (end is Alignment)
              ? end.alongSize(rect.size)
              : (end as AlignmentDirectional)
                  .resolve(TextDirection.ltr)
                  .alongSize(rect.size);

      return gradient.createShader(Rect.fromPoints(beginOffset, endOffset));
    },
    child: this,
  );
}
