import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:power_bill/models/enums/lottie_enum.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';

class LoattieLoader extends StatelessWidget {
  const LoattieLoader(
    LottieEnum lottieEnum, {
    super.key,
    double? height,
    double? width,
    BoxFit fit = BoxFit.contain,
    bool loop = false,
    bool animate = true,
    VoidCallback? onPressed,
    String? label,
  }) : _lottieEnum = lottieEnum,
       _height = height,
       _width = width,
       _fit = fit,
       _loop = loop,
       _animate = animate,
       _onPressed = onPressed,
       _label = label;

  final LottieEnum _lottieEnum;
  final double? _height;
  final double? _width;
  final BoxFit _fit;
  final bool _loop;
  final bool _animate;
  final VoidCallback? _onPressed;
  final String? _label;

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: _onPressed,
    tooltip: _label,
    icon: Lottie.asset(
      _lottieEnum.path,
      height: _height,
      width: _width,
      backgroundLoading: true,
      fit: _fit,
      bundle: context.assetBundle,
      filterQuality: FilterQuality.high,
      repeat: _loop,
      animate: _animate,
      errorBuilder: (_, __, ___) => const CircularProgressIndicator.adaptive(),
      renderCache: RenderCache.raster,
      key: key,
    ),
  );
}
