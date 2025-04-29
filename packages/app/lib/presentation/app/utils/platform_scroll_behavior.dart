import 'package:flutter/material.dart';
import 'package:power_bill/presentation/extensions/build_context_extension.dart';

class PlatformScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    if (context.isApple) return const BouncingScrollPhysics();
    return const MaterialScrollBehavior().getScrollPhysics(context);
  }
}
